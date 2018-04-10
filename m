From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland: 1.14.0 -> 1.15.0
Date: Tue, 10 Apr 2018 20:05:10 +0000
Message-ID: <38691.c380229384@nixpkgs.nixlore.dev>
In-Reply-To: <38691@nixpkgs.nixlore.dev>
References: <38691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38691#issuecomment-380229384
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38691&attempt_id=67ce6902-7379-4668-a404-d4142b710980)

Attempted: wayland

Partial log (click to expand)
```
shrinking /nix/store/s9kdf5l2fbsyr9fd97ayawdh5jj9qhrx-wayland-1.15.0/bin/wayland-scanner
shrinking /nix/store/s9kdf5l2fbsyr9fd97ayawdh5jj9qhrx-wayland-1.15.0/lib/libwayland-egl.so.1.0.0
shrinking /nix/store/s9kdf5l2fbsyr9fd97ayawdh5jj9qhrx-wayland-1.15.0/lib/libwayland-cursor.so.0.0.0
shrinking /nix/store/s9kdf5l2fbsyr9fd97ayawdh5jj9qhrx-wayland-1.15.0/lib/libwayland-client.so.0.3.0
shrinking /nix/store/s9kdf5l2fbsyr9fd97ayawdh5jj9qhrx-wayland-1.15.0/lib/libwayland-server.so.0.1.0
strip is /nix/store/j7d4mr0ikv974ig7yzhknpsq288js4bs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/s9kdf5l2fbsyr9fd97ayawdh5jj9qhrx-wayland-1.15.0/lib  /nix/store/s9kdf5l2fbsyr9fd97ayawdh5jj9qhrx-wayland-1.15.0/bin
patching script interpreter paths in /nix/store/s9kdf5l2fbsyr9fd97ayawdh5jj9qhrx-wayland-1.15.0
checking for references to /build in /nix/store/s9kdf5l2fbsyr9fd97ayawdh5jj9qhrx-wayland-1.15.0...
/nix/store/s9kdf5l2fbsyr9fd97ayawdh5jj9qhrx-wayland-1.15.0
```
