From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cytoscape: 3.6.0 -> 3.6.1
Date: Wed, 11 Apr 2018 08:44:31 +0000
Message-ID: <38740.c380375538@nixpkgs.nixlore.dev>
In-Reply-To: <38740@nixpkgs.nixlore.dev>
References: <38740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38740#issuecomment-380375538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38740&attempt_id=bd842739-4078-4bb5-b1dd-3a6afe0ef779)

Attempted: cytoscape

Partial log (click to expand)
```
'sampleData/galFiltered.nodeAttrTable.xlsx' -> '/nix/store/p0pqsqrg82x6ny1wvqg9pg9c8ysb5jvk-cytoscape-3.6.1/share/sampleData/galFiltered.nodeAttrTable.xlsx'
'sampleData/galFiltered.sif' -> '/nix/store/p0pqsqrg82x6ny1wvqg9pg9c8ysb5jvk-cytoscape-3.6.1/share/sampleData/galFiltered.sif'
post-installation fixup
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/p0pqsqrg82x6ny1wvqg9pg9c8ysb5jvk-cytoscape-3.6.1/bin
patching script interpreter paths in /nix/store/p0pqsqrg82x6ny1wvqg9pg9c8ysb5jvk-cytoscape-3.6.1
/nix/store/p0pqsqrg82x6ny1wvqg9pg9c8ysb5jvk-cytoscape-3.6.1/share/framework/bin/karaf: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/p0pqsqrg82x6ny1wvqg9pg9c8ysb5jvk-cytoscape-3.6.1/share/.cytoscape.sh-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/bash"
/nix/store/p0pqsqrg82x6ny1wvqg9pg9c8ysb5jvk-cytoscape-3.6.1/share/gen_vmoptions.sh: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/p0pqsqrg82x6ny1wvqg9pg9c8ysb5jvk-cytoscape-3.6.1
```
