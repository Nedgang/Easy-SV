requirements:
	pip install cnvpytor
	apptainer pull shub://Clinical-Genomics/MIP:manta-1.6.0
	wget https://github.com/Illumina/manta/releases/download/v1.6.0/manta-1.6.0.centos6_x86_64.tar.bz2
	tar -xjf ./manta-1.6.0.centos6_x86_64.tar.bz2
	mv manta-1.6.0.centos6_x86_64 manta/tool_manta
	rm ./manta-1.6.0.centos6_x86_64.tar.bz2
	apptainer pull smoove.sif docker://brentp/smoove
	mv smoove.sif smoove/smoove.sif
	mkdir smoove/auxiliar_files
	wget https://github.com/hall-lab/speedseq/blob/master/annotations/exclude.cnvnator_100bp.GRCh38.20170403.bed -O smoove/auxiliar_files/exclusion_list_smoove_GRCh38.bed
	wget https://github.com/hall-lab/speedseq/blob/master/annotations/ceph18.b37.lumpy.exclude.2014-01-15.bed -O smoove/auxiliar_files/exclusion_list_smoove_GRCh37.bed
