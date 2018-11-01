From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom, atom-beta: 1.32.0 -> 1.32.1, 1.33.0-beta0 -> 1.33.0-beta1
Date: Thu, 01 Nov 2018 14:48:15 +0000
Message-ID: <49590.c435064028@nixpkgs.nixlore.dev>
In-Reply-To: <49590@nixpkgs.nixlore.dev>
References: <49590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49590#issuecomment-435064028
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49590&attempt_id=c7274b37-3bbb-4940-821d-48e7ca434884)

Attempted: atom, atom-beta

Partial log (click to expand)
```
/nix/store/3l8ch06lz4znqgpqbifd3crmjb9a5bi6-atom-1.32.1/share/atom/resources/app.asar.unpacked/node_modules/github/bin/git-askpass-atom.sh: interpreter directive changed from "/bin/sh" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/sh"
/nix/store/3l8ch06lz4znqgpqbifd3crmjb9a5bi6-atom-1.32.1/bin/.atom-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/r47p5pzx52m3n34vdgqpk5rvqgm0m24m-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/3l8ch06lz4znqgpqbifd3crmjb9a5bi6-atom-1.32.1...
file /nix/store/aqafqrbyfzsx1jia63lhxrb4r3hnl0z4-atom-beta-1.33.0-beta1/share/atom-beta/atom had a PT_GNU_STACK program header, converted
file /nix/store/aqafqrbyfzsx1jia63lhxrb4r3hnl0z4-atom-beta-1.33.0-beta1/share/atom-beta/resources/app/apm/bin/node had a PT_GNU_STACK program header, converted
cannot find section .dynamic
file /nix/store/3l8ch06lz4znqgpqbifd3crmjb9a5bi6-atom-1.32.1/share/atom/atom had a PT_GNU_STACK program header, converted
file /nix/store/3l8ch06lz4znqgpqbifd3crmjb9a5bi6-atom-1.32.1/share/atom/resources/app/apm/bin/node had a PT_GNU_STACK program header, converted
/nix/store/3l8ch06lz4znqgpqbifd3crmjb9a5bi6-atom-1.32.1
/nix/store/aqafqrbyfzsx1jia63lhxrb4r3hnl0z4-atom-beta-1.33.0-beta1
```
