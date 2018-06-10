From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cura: 3.2.1 -> 3.3.1
Date: Sun, 10 Jun 2018 10:14:11 +0000
Message-ID: <41623.c396037346@nixpkgs.nixlore.dev>
In-Reply-To: <41623@nixpkgs.nixlore.dev>
References: <41623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41623#issuecomment-396037346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41623&attempt_id=e30cd2d7-a3bd-49ef-b4bf-277af7dac794)

Attempted: cura, curaengine

The following builds were skipped because they don't evaluate on x86_64-linux: libarcus

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vkc0lq65ww9n1lmmqas0p2wcvbghn510-cura-3.3.1
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vkc0lq65ww9n1lmmqas0p2wcvbghn510-cura-3.3.1/lib  /nix/store/vkc0lq65ww9n1lmmqas0p2wcvbghn510-cura-3.3.1/bin
patching script interpreter paths in /nix/store/vkc0lq65ww9n1lmmqas0p2wcvbghn510-cura-3.3.1
/nix/store/vkc0lq65ww9n1lmmqas0p2wcvbghn510-cura-3.3.1/bin/cura: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/rsa1rsd6c6szy0dmi61599b33aqiy269-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/vkc0lq65ww9n1lmmqas0p2wcvbghn510-cura-3.3.1...
wrapping `/nix/store/vkc0lq65ww9n1lmmqas0p2wcvbghn510-cura-3.3.1/bin/cura'...
postPatchMkspecs
postPatchMkspecs
```
