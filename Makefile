requirements:
	pip install cnvpytor
	apptainer pull shub://Clinical-Genomics/MIP:manta-1.6.0
	wget https://github.com/Illumina/manta/releases/download/v1.6.0/manta-1.6.0.centos6_x86_64.tar.bz2
	tar -xjf ./manta-1.6.0.centos6_x86_64.tar.bz2
	mv manta-1.6.0.centos6_x86_64 manta/tool_manta
	rm ./manta-1.6.0.centos6_x86_64.tar.bz2
	apptainer pull smoove.sif docker://brentp/smoove
	mv smoove.sif smoove/smoove.sif
