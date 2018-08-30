From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weston: 4.0.0 -> 5.0.0
Date: Thu, 30 Aug 2018 17:11:53 +0000
Message-ID: <45798.c417396093@nixpkgs.nixlore.dev>
In-Reply-To: <45798@nixpkgs.nixlore.dev>
References: <45798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45798#issuecomment-417396093
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45798&attempt_id=cb6f6340-9470-4696-bf10-08d27fff7e73)

Attempted: weston

Partial log (click to expand)
```
shrinking /nix/store/bgm7w5y501gs1a3pavn54pr3h3gzgcjy-weston-5.0.0/bin/weston-launch
shrinking /nix/store/bgm7w5y501gs1a3pavn54pr3h3gzgcjy-weston-5.0.0/bin/weston
shrinking /nix/store/bgm7w5y501gs1a3pavn54pr3h3gzgcjy-weston-5.0.0/bin/weston-info
shrinking /nix/store/bgm7w5y501gs1a3pavn54pr3h3gzgcjy-weston-5.0.0/bin/wcap-decode
gzipping man pages under /nix/store/bgm7w5y501gs1a3pavn54pr3h3gzgcjy-weston-5.0.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/bgm7w5y501gs1a3pavn54pr3h3gzgcjy-weston-5.0.0/lib  /nix/store/bgm7w5y501gs1a3pavn54pr3h3gzgcjy-weston-5.0.0/libexec  /nix/store/bgm7w5y501gs1a3pavn54pr3h3gzgcjy-weston-5.0.0/bin
patching script interpreter paths in /nix/store/bgm7w5y501gs1a3pavn54pr3h3gzgcjy-weston-5.0.0
checking for references to /build in /nix/store/bgm7w5y501gs1a3pavn54pr3h3gzgcjy-weston-5.0.0...
/nix/store/bgm7w5y501gs1a3pavn54pr3h3gzgcjy-weston-5.0.0
```
