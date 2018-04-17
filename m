From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 2.0.0-rc1 -> 2.0.0-rc2
Date: Tue, 17 Apr 2018 19:28:44 +0000
Message-ID: <39077.c382113147@nixpkgs.nixlore.dev>
In-Reply-To: <39077@nixpkgs.nixlore.dev>
References: <39077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39077#issuecomment-382113147
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39077&attempt_id=60535aea-2786-45a8-97c9-0051c5a8b6cf)

Attempted: freerdp

Partial log (click to expand)
```
shrinking /nix/store/vwvqil0i863ryhpnh2kyjkyb2qf3qdn6-freerdp-2.0.0-rc2/bin/xfreerdp
shrinking /nix/store/vwvqil0i863ryhpnh2kyjkyb2qf3qdn6-freerdp-2.0.0-rc2/bin/wlfreerdp
shrinking /nix/store/vwvqil0i863ryhpnh2kyjkyb2qf3qdn6-freerdp-2.0.0-rc2/bin/freerdp-shadow-cli
shrinking /nix/store/vwvqil0i863ryhpnh2kyjkyb2qf3qdn6-freerdp-2.0.0-rc2/bin/winpr-hash
shrinking /nix/store/vwvqil0i863ryhpnh2kyjkyb2qf3qdn6-freerdp-2.0.0-rc2/bin/winpr-makecert
gzipping man pages under /nix/store/vwvqil0i863ryhpnh2kyjkyb2qf3qdn6-freerdp-2.0.0-rc2/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vwvqil0i863ryhpnh2kyjkyb2qf3qdn6-freerdp-2.0.0-rc2/lib  /nix/store/vwvqil0i863ryhpnh2kyjkyb2qf3qdn6-freerdp-2.0.0-rc2/bin
patching script interpreter paths in /nix/store/vwvqil0i863ryhpnh2kyjkyb2qf3qdn6-freerdp-2.0.0-rc2
checking for references to /build in /nix/store/vwvqil0i863ryhpnh2kyjkyb2qf3qdn6-freerdp-2.0.0-rc2...
```
