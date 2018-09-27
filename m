From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] google-chrome, treewide: fix patchelf usages to not crash constantly, patchelf as native
Date: Thu, 27 Sep 2018 23:17:04 +0000
Message-ID: <47444.c425271968@nixpkgs.nixlore.dev>
In-Reply-To: <47444@nixpkgs.nixlore.dev>
References: <47444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47444#issuecomment-425271968
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47444&attempt_id=5297f748-8d68-47cb-9558-9c38f5761540)

Attempted: virtualbox

The following builds were skipped because they don't evaluate on x86_64-linux: google-chrome

Partial log (click to expand)
```
patchelf: cannot find section '.dynamic'. The input file is most likely statically linked
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
patchelf: wrong ELF type
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/v3wdajb2kbwia7rpic1nqk69g7yh8dsf-virtualbox-5.2.14-modsrc
/nix/store/v3wdajb2kbwia7rpic1nqk69g7yh8dsf-virtualbox-5.2.14-modsrc/build_in_tmp: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/v3wdajb2kbwia7rpic1nqk69g7yh8dsf-virtualbox-5.2.14-modsrc...
postPatchMkspecs
```
