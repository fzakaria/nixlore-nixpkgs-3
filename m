From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] renderdoc: 0.91 -> 1.0
Date: Sat, 14 Jul 2018 19:54:58 +0000
Message-ID: <43159.c405046041@nixpkgs.nixlore.dev>
In-Reply-To: <43159@nixpkgs.nixlore.dev>
References: <43159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43159#issuecomment-405046041
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43159&attempt_id=21988d02-ae40-48d7-9c72-100c4d1e95f9)

Attempted: renderdoc

Partial log (click to expand)
```
shrinking /nix/store/5a53r6wjbbhpqawvxbdpg0xr3j30iqjj-renderdoc-1.0/bin/.renderdoccmd-wrapped
shrinking /nix/store/5a53r6wjbbhpqawvxbdpg0xr3j30iqjj-renderdoc-1.0/bin/.qrenderdoc-wrapped
shrinking /nix/store/5a53r6wjbbhpqawvxbdpg0xr3j30iqjj-renderdoc-1.0/lib/librenderdoc.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5a53r6wjbbhpqawvxbdpg0xr3j30iqjj-renderdoc-1.0/lib  /nix/store/5a53r6wjbbhpqawvxbdpg0xr3j30iqjj-renderdoc-1.0/bin
patching script interpreter paths in /nix/store/5a53r6wjbbhpqawvxbdpg0xr3j30iqjj-renderdoc-1.0
checking for references to /build in /nix/store/5a53r6wjbbhpqawvxbdpg0xr3j30iqjj-renderdoc-1.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/5a53r6wjbbhpqawvxbdpg0xr3j30iqjj-renderdoc-1.0
```
