function [area_val, area_label]  = CompileData(datapath)
%load the spikes
[st_mat,~,st_depth] = LoadSpikes(datapath);

%temporally bin more (if desired)
st_norm = st_mat;
st_norm = cellfun(@(x) x(1:2:end,:)+x(2:2:end,:),st_norm,'UniformOutput',0);

%get the anatomical locations
neu_area = LoadEphysAnatomicalLocations(datapath,st_depth);
neu_area = cat(2,neu_area{:});

%parse activity per parent region 
[area_val, area_label] = ParseByArea(cat(2,st_norm{:})',neu_area,'general');

%clean up areas %third input is the min # of spikes to keep area
[area_val, area_label] = CleanUpAreas(area_val, area_label, 10); 

end