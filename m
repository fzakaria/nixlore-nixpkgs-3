From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playerctl: 0.6.0 -> 0.6.1
Date: Wed, 18 Jul 2018 15:57:57 +0000
Message-ID: <43743.c405982860@nixpkgs.nixlore.dev>
In-Reply-To: <43743@nixpkgs.nixlore.dev>
References: <43743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43743#issuecomment-405982860
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43743&attempt_id=f4bac593-40d7-4a26-9d2a-495a5ac7fb47)

Attempted: playerctl

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9rg6d9fqsm67mh8idrli9scy6imnzggm-playerctl-0.6.1
shrinking /nix/store/9rg6d9fqsm67mh8idrli9scy6imnzggm-playerctl-0.6.1/lib/libplayerctl-1.0.so.0.0.0
shrinking /nix/store/9rg6d9fqsm67mh8idrli9scy6imnzggm-playerctl-0.6.1/bin/playerctl
gzipping man pages under /nix/store/9rg6d9fqsm67mh8idrli9scy6imnzggm-playerctl-0.6.1/share/man/
strip is /nix/store/90vmpr41dzsx350k5argycaf693hnl1l-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9rg6d9fqsm67mh8idrli9scy6imnzggm-playerctl-0.6.1/lib  /nix/store/9rg6d9fqsm67mh8idrli9scy6imnzggm-playerctl-0.6.1/bin
patching script interpreter paths in /nix/store/9rg6d9fqsm67mh8idrli9scy6imnzggm-playerctl-0.6.1
checking for references to /build in /nix/store/9rg6d9fqsm67mh8idrli9scy6imnzggm-playerctl-0.6.1...
/nix/store/9rg6d9fqsm67mh8idrli9scy6imnzggm-playerctl-0.6.1
```
