From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kid3: 3.6.0 -> 3.6.1
Date: Thu, 26 Apr 2018 19:23:12 +0000
Message-ID: <39544.c384760927@nixpkgs.nixlore.dev>
In-Reply-To: <39544@nixpkgs.nixlore.dev>
References: <39544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39544#issuecomment-384760927
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39544&attempt_id=049c8674-e172-4e14-9238-26f03f53cf12)

Attempted: kid3

Partial log (click to expand)
```
shrinking /nix/store/frn5bzzva0ysc1vk9adf7lwmlqg28br9-kid3-3.6.1/lib/kid3/libkid3-core.so.3.6.1
shrinking /nix/store/frn5bzzva0ysc1vk9adf7lwmlqg28br9-kid3-3.6.1/lib/kid3/libkid3-gui.so.3.6.1
shrinking /nix/store/frn5bzzva0ysc1vk9adf7lwmlqg28br9-kid3-3.6.1/bin/kid3-cli
shrinking /nix/store/frn5bzzva0ysc1vk9adf7lwmlqg28br9-kid3-3.6.1/bin/.kid3-qt-wrapped
gzipping man pages under /nix/store/frn5bzzva0ysc1vk9adf7lwmlqg28br9-kid3-3.6.1/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/frn5bzzva0ysc1vk9adf7lwmlqg28br9-kid3-3.6.1/lib  /nix/store/frn5bzzva0ysc1vk9adf7lwmlqg28br9-kid3-3.6.1/bin
patching script interpreter paths in /nix/store/frn5bzzva0ysc1vk9adf7lwmlqg28br9-kid3-3.6.1
checking for references to /build in /nix/store/frn5bzzva0ysc1vk9adf7lwmlqg28br9-kid3-3.6.1...
/nix/store/frn5bzzva0ysc1vk9adf7lwmlqg28br9-kid3-3.6.1
```
