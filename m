From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hubicfuse: 3.0.0 -> 3.0.1
Date: Tue, 27 Feb 2018 03:37:53 +0000
Message-ID: <35729.c368736766@nixpkgs.nixlore.dev>
In-Reply-To: <35729@nixpkgs.nixlore.dev>
References: <35729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35729#issuecomment-368736766
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35729&attempt_id=2a0be90f-1a0c-4fe9-a1b5-85fd3bd2a7be)

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qgq44nx49v11cxjnidzk5i67dg3f2a7j-hubicfuse-3.0.1
shrinking /nix/store/qgq44nx49v11cxjnidzk5i67dg3f2a7j-hubicfuse-3.0.1/bin/hubicfuse
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/qgq44nx49v11cxjnidzk5i67dg3f2a7j-hubicfuse-3.0.1/bin  /nix/store/qgq44nx49v11cxjnidzk5i67dg3f2a7j-hubicfuse-3.0.1/sbin
patching script interpreter paths in /nix/store/qgq44nx49v11cxjnidzk5i67dg3f2a7j-hubicfuse-3.0.1
/nix/store/qgq44nx49v11cxjnidzk5i67dg3f2a7j-hubicfuse-3.0.1/bin/hubic_token: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/qgq44nx49v11cxjnidzk5i67dg3f2a7j-hubicfuse-3.0.1...
moving /nix/store/qgq44nx49v11cxjnidzk5i67dg3f2a7j-hubicfuse-3.0.1/sbin/* to /nix/store/qgq44nx49v11cxjnidzk5i67dg3f2a7j-hubicfuse-3.0.1/bin
/nix/store/qgq44nx49v11cxjnidzk5i67dg3f2a7j-hubicfuse-3.0.1
```
