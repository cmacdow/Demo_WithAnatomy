function probe_ccf = AreaAcryonym(probe_ccf,st)

%Camden MacDowell - timeless
%probe_ccf is the structure of detailed id, parent id, and labels to
%replace with acroynums

if ischar(st) %if path is the directory
    st = loadStructureTree([st filesep 'structure_tree_safe_2017.csv']);
end

%replace detailed (the ids here were save incorrectly, so just use the
%labels for right now)... 
a_list = table2cell([st(:,22),st(:,5)]);
id_list = unique([probe_ccf.detailed_label]);
for i = 1:numel(id_list)
    %get the acryonym index
    idx = find(strcmp(cat(1,a_list(:,1)),id_list{i})==1);
    %there are some unassigned regions in the atlas
    if isempty(idx)
       acro = 'na';
    else
       acro = a_list{idx,2};
    end    
    idx_replace = find(strcmp(cat(1,probe_ccf.detailed_label),id_list{i})==1);
    for j = 1:numel(idx_replace) %lazy mans version
        probe_ccf(idx_replace(j)).detailed_label = {acro};
    end
end

%replace parent
a_list = table2cell([st(:,2),st(:,5)]);
id_list = unique([probe_ccf.parent_id]);
for i = 1:numel(id_list)
    %get the acryonym index
    idx = find(cat(1,a_list{:,1})==id_list(i));
    %there are some unassigned regions in the atlas
    if isempty(idx)
       acro = 'na';
    else
       acro = a_list{idx,2};
    end    
    idx_replace = find([probe_ccf.parent_id]==id_list(i));
    for j = idx_replace %lazy mans version
        probe_ccf(j).parent_label = {acro};
    end
end



end
