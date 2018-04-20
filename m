From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjpeg_original: fix hash
Date: Fri, 20 Apr 2018 04:31:28 +0000
Message-ID: <39181.c382972339@nixpkgs.nixlore.dev>
In-Reply-To: <39181@nixpkgs.nixlore.dev>
References: <39181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39181#issuecomment-382972339
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39181&attempt_id=ff7b21b8-a6d5-4c05-a51a-a51bc710a43b)

Attempted: libjpeg_original

Partial log (click to expand)
```
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/znrl8dn6rmfidgimrvxl6p7v8bvcizhv-libjpeg-9c-dev/lib
patching script interpreter paths in /nix/store/znrl8dn6rmfidgimrvxl6p7v8bvcizhv-libjpeg-9c-dev
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/r5xd8mrcvxd63aak6j9smdpqm1143jmv-libjpeg-9c/lib
patching script interpreter paths in /nix/store/r5xd8mrcvxd63aak6j9smdpqm1143jmv-libjpeg-9c
gzipping man pages under /nix/store/q6ymlk1mx0k3cj2nsxm91h6na70lrrm6-libjpeg-9c-man/share/man/
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/q6ymlk1mx0k3cj2nsxm91h6na70lrrm6-libjpeg-9c-man
/nix/store/0fyj3crvjrcbxqfycxlymaawf7pd3b34-libjpeg-9c-bin
```
