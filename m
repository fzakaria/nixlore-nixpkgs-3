From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport: godot: 2.1.4 -> 3.0 + godot_headers
Date: Tue, 27 Mar 2018 21:18:51 +0000
Message-ID: <37937.c376678983@nixpkgs.nixlore.dev>
In-Reply-To: <37937@nixpkgs.nixlore.dev>
References: <37937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37937#issuecomment-376678983
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37937&attempt_id=e364851d-fc47-44c9-820b-f55d5cae5814)

Attempted: godot

Partial log (click to expand)
```
scons: done building targets.
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hf24yzfdylsdyy0ff7ysif4796apiq5v-godot-3.0.2
shrinking /nix/store/hf24yzfdylsdyy0ff7ysif4796apiq5v-godot-3.0.2/bin/godot
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hf24yzfdylsdyy0ff7ysif4796apiq5v-godot-3.0.2/bin
patching script interpreter paths in /nix/store/hf24yzfdylsdyy0ff7ysif4796apiq5v-godot-3.0.2
checking for references to /build in /nix/store/hf24yzfdylsdyy0ff7ysif4796apiq5v-godot-3.0.2...
/nix/store/hf24yzfdylsdyy0ff7ysif4796apiq5v-godot-3.0.2
```
