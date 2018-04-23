From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qlcplus: 4.11.1 -> 4.11.2
Date: Mon, 23 Apr 2018 17:55:43 +0000
Message-ID: <39376.c383665740@nixpkgs.nixlore.dev>
In-Reply-To: <39376@nixpkgs.nixlore.dev>
References: <39376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39376#issuecomment-383665740
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39376&attempt_id=1a06256f-f88e-4c49-afee-f7106567cc22)

Attempted: qlcplus

Partial log (click to expand)
```
shrinking /nix/store/hdaa9ww9rmi18qv5yvzmlcyv7c828mbj-qlcplus-4.11.2/lib/libqlcpluswebaccess.so.1.0.0
shrinking /nix/store/hdaa9ww9rmi18qv5yvzmlcyv7c828mbj-qlcplus-4.11.2/bin/qlcplus
shrinking /nix/store/hdaa9ww9rmi18qv5yvzmlcyv7c828mbj-qlcplus-4.11.2/bin/qlcplus-fixtureeditor
gzipping man pages under /nix/store/hdaa9ww9rmi18qv5yvzmlcyv7c828mbj-qlcplus-4.11.2/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hdaa9ww9rmi18qv5yvzmlcyv7c828mbj-qlcplus-4.11.2/lib  /nix/store/hdaa9ww9rmi18qv5yvzmlcyv7c828mbj-qlcplus-4.11.2/bin
patching script interpreter paths in /nix/store/hdaa9ww9rmi18qv5yvzmlcyv7c828mbj-qlcplus-4.11.2
checking for references to /build in /nix/store/hdaa9ww9rmi18qv5yvzmlcyv7c828mbj-qlcplus-4.11.2...
postPatchMkspecs
postPatchMkspecs
```
