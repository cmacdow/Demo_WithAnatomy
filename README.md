Associated manuscript: Multiplexed Subspaces Route Neural Activity Across Brain-wide Networks

Folder contains subdirectories with datafiles that map probe locations to their corresponding anatomical region as derived from probe tracks/histology referenced to the allen brain atlas. Also included is a small repo that walks through a demo of loading the neural activity across all 4 probes from a recording and parsing them by anatomical locations. End result is a matrix of spiking activity per unit x time for each brain region. Also included a simple correlogram plot to help visualize spiking relationships between regions. 

Corresponds to the data provided at https://doi.org/10.5061/dryad.gxd2547x8 see readme and methods at that link for additional details

Add the following files from each recording to the corresponding directories of their ephys data from the data link above: "CameraFrameFrontEdgeTimes" "probe_ccf_xvalidated"

Then run: datapath = '/MATLAB Drive/Mouse334_06_10_2021/'; %this will be the directory to the recording with the ephys data, ap_opts, and the newly added camera times and probe locations' ExamplePipeline(datapath)

The output will be a correlalogram showing relationships of spikes per region.
