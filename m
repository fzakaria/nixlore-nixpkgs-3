From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libetpan: 1.6 -> 1.8
Date: Thu, 08 Mar 2018 05:39:39 +0000
Message-ID: <36488.c371385222@nixpkgs.nixlore.dev>
In-Reply-To: <36488@nixpkgs.nixlore.dev>
References: <36488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36488#issuecomment-371385222
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36488&attempt_id=e8733a2a-b2eb-46fe-a398-8a20a5b1220c)

Partial log (click to expand)
```
installing
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/xcxj96hmxqx8rb1ip7zj0gspm9w8i1l5-mailcore2-0.6.2
shrinking /nix/store/xcxj96hmxqx8rb1ip7zj0gspm9w8i1l5-mailcore2-0.6.2/lib/libMailCore.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/xcxj96hmxqx8rb1ip7zj0gspm9w8i1l5-mailcore2-0.6.2/lib 
patching script interpreter paths in /nix/store/xcxj96hmxqx8rb1ip7zj0gspm9w8i1l5-mailcore2-0.6.2
checking for references to /tmp/nix-build-mailcore2-0.6.2.drv-0 in /nix/store/xcxj96hmxqx8rb1ip7zj0gspm9w8i1l5-mailcore2-0.6.2...
/nix/store/xcxj96hmxqx8rb1ip7zj0gspm9w8i1l5-mailcore2-0.6.2
```
