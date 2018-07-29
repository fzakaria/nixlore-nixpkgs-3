From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] grv: 0.1.2 -> 0.2.0
Date: Sun, 29 Jul 2018 11:40:37 +0000
Message-ID: <44137.c408670550@nixpkgs.nixlore.dev>
In-Reply-To: <44137@nixpkgs.nixlore.dev>
References: <44137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44137#issuecomment-408670550
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44137&attempt_id=79393b28-9bde-4ce7-aad6-8fb9e72e9542)

Attempted: blsd, libgit2_0_27

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/8ydy5c1l46vblnda9sj93rxg2mrvclcm-blsd-2017-07-27-bin
shrinking /nix/store/8ydy5c1l46vblnda9sj93rxg2mrvclcm-blsd-2017-07-27-bin/bin/blsd
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8ydy5c1l46vblnda9sj93rxg2mrvclcm-blsd-2017-07-27-bin/bin
patching script interpreter paths in /nix/store/8ydy5c1l46vblnda9sj93rxg2mrvclcm-blsd-2017-07-27-bin
checking for references to /build in /nix/store/8ydy5c1l46vblnda9sj93rxg2mrvclcm-blsd-2017-07-27-bin...
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
/nix/store/8ydy5c1l46vblnda9sj93rxg2mrvclcm-blsd-2017-07-27-bin
/nix/store/lbs39ry6jbsnb85aalrdfyqak3k39b64-libgit2-0.27.3
```
