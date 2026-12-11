function ExamplePipeline(datapath) 
%datapath is the location of the recording that you want to load (e.g.,
%'Mouse331_06_12_2021'

if nargin<1
    datapath = '/MATLAB Drive/Mouse331_06_12_2021/';
end

[area_val, area_label]  = CompileData(datapath);

%plot a correlogram of spiking activity between anatomical locations

PlotExampleCorrellelogram(area_val, area_label);

end