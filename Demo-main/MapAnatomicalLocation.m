function neu_area = MapAnatomicalLocation(allen_atlas_path,probe_ccf_path,neu_depth,cur_probe)
%Camden MacDowell - adapted from APeters AP_align_probe_histology
%Neu depth is the position FROM THE SURFACE (dorsal-most spike). 

if ischar(allen_atlas_path) %if path is the directory
    st = loadStructureTree([allen_atlas_path filesep 'structure_tree_safe_2017.csv']);
else 
    st = allen_atlas_path;
end

if ischar(probe_ccf_path) %if a path to the directory
    probe_ccf = load(probe_ccf_path);
    probe_ccf = probe_ccf.probe_ccf;
else %assume a struct
    probe_ccf = probe_ccf_path;
end    

% Convert probe CCF coordinates to the depth along the electrode (*10 to convert to um)
% (use the dorsal-most coordinate as the reference point)    
[~,dv_sort_idx] = sort(probe_ccf(cur_probe).trajectory_coords(:,2));

probe_trajectory_depths = ...
    pdist2(probe_ccf(cur_probe).trajectory_coords, ...
    probe_ccf(cur_probe).trajectory_coords((dv_sort_idx == 1),:))*10;    

%get the area label for each neuron
% probe_trajectory_depths is well sampled (10um) so no need to interpolate
neu_area = struct();
for cur_n = 1:numel(neu_depth)
   [~,idx] = min(abs(probe_trajectory_depths-neu_depth(cur_n)));
   id = probe_ccf(cur_probe).trajectory_areas(idx);
   parent_id = st.parent_structure_id(id);
   neu_area(cur_n).detailed_id = id;
   neu_area(cur_n).detailed_label = st.safe_name(id);
   neu_area(cur_n).parent_id = parent_id;
   neu_area(cur_n).parent_label = st.safe_name(st.id==parent_id);   
end



end %function end