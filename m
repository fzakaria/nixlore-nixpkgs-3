From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: use ${stdenv.shell} instead of /bin/sh where possible
Date: Thu, 17 Jan 2019 09:40:10 +0000
Message-ID: <54094.c455106399@nixpkgs.nixlore.dev>
In-Reply-To: <54094@nixpkgs.nixlore.dev>
References: <54094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54094#issuecomment-455106399
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, these packages failed. I'm looking into it:
- ~monosat~ already broken
- ~mysqlWorkbench~ already broken
- ~ntopng~ already broken
- ~python27Packages.zake~ already broken
- ~python37Packages.monosat~ already broken
- ~python37Packages.zake~ already broken
- ~rapid-photo-downloader~ already broken
- ~trigger~ already broken
- ~udisks1~ already broken
- ~udisks_glue~ already broken
- ~xfstests~ already broken
- ~astah-community~ unfree
- ~beegfs~ unfree
- ~bgnet~ unfree
- ~crashplan~ unfree
- ~dbvisualizer~ unfree
- ~elasticsearch~ unfree
- ~lattice-diamond~ unfree
- ~megacli~ unfree
- ~oracleXE~ unfree
- ~smartgithg~ unfree
- ~sqldeveloper~ unfree
- ~teensyduino~ unfree
- ~vessel~ unfree
- ~WorldofGoo~ unfree
- ~WorldOfGooDemo~ unfree
- ~yandex-disk~ unfree
- ~pyload~ unfree
- ~airwave~ already broken
- ~areca~ already broken
- ~bazel-deps~ already broken
- ~dotnetPackages.ExtCore~ already broken
- ~dotnetPackages.FSharpAutoComplete~ already broken
- ~dotnetPackages.FSharpCompilerService~ already broken
- ~elasticsearchPlugins.discovery-ec2~ already broken
- ~elasticsearchPlugins.elasticsearch_analysis_lemmagen~ already broken
- ~elasticsearchPlugins.search_guard~ already broken
- ~lumo~ already broken
- ~linuxPackages-libre.bbswitch~ already broken
- ~linuxPackages-libre.tp_smapi~ already broken
