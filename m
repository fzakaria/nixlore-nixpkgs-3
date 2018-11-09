From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-jena-fuseki: 3.8.0 -> 3.9.0
Date: Fri, 09 Nov 2018 23:55:53 +0000
Message-ID: <50088.c437531856@nixpkgs.nixlore.dev>
In-Reply-To: <50088@nixpkgs.nixlore.dev>
References: <50088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50088#issuecomment-437531856
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50088&attempt_id=86412659-64d5-4a08-b5e1-4827889171ae)

Attempted: apache-jena-fuseki

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/njc4rkx32hg2lv2hsyspka4imirp5nqi-apache-jena-fuseki-3.9.0
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/njc4rkx32hg2lv2hsyspka4imirp5nqi-apache-jena-fuseki-3.9.0/bin
patching script interpreter paths in /nix/store/njc4rkx32hg2lv2hsyspka4imirp5nqi-apache-jena-fuseki-3.9.0
/nix/store/njc4rkx32hg2lv2hsyspka4imirp5nqi-apache-jena-fuseki-3.9.0/fuseki: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
/nix/store/njc4rkx32hg2lv2hsyspka4imirp5nqi-apache-jena-fuseki-3.9.0/fuseki-server: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/njc4rkx32hg2lv2hsyspka4imirp5nqi-apache-jena-fuseki-3.9.0/fuseki-backup: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/njc4rkx32hg2lv2hsyspka4imirp5nqi-apache-jena-fuseki-3.9.0...
/nix/store/njc4rkx32hg2lv2hsyspka4imirp5nqi-apache-jena-fuseki-3.9.0
```
