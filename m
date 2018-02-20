From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ncurses6: 20171125 -> 6.1
Date: Tue, 20 Feb 2018 20:31:52 +0000
Message-ID: <34477.c367109371@nixpkgs.nixlore.dev>
In-Reply-To: <34477@nixpkgs.nixlore.dev>
References: <34477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34477#issuecomment-367109371
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34477&attempt_id=6c9f0af7-21da-4acf-b140-4dac9750c36a)

Partial log (click to expand)
```
rmdir: failed to remove '/nix/store/5scfwj07hab52rzwc0vld1aa0jvm8mjc-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/5scfwj07hab52rzwc0vld1aa0jvm8mjc-ncurses-6.1-dev/bin/tabs to /nix/store/j5fwvjw7digisrbrlgfcclzbidf6jnsq-ncurses-6.1/bin/tabs
rmdir: failed to remove '/nix/store/5scfwj07hab52rzwc0vld1aa0jvm8mjc-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/5scfwj07hab52rzwc0vld1aa0jvm8mjc-ncurses-6.1-dev/bin/tic to /nix/store/j5fwvjw7digisrbrlgfcclzbidf6jnsq-ncurses-6.1/bin/tic
rmdir: failed to remove '/nix/store/5scfwj07hab52rzwc0vld1aa0jvm8mjc-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/5scfwj07hab52rzwc0vld1aa0jvm8mjc-ncurses-6.1-dev/bin/tput to /nix/store/j5fwvjw7digisrbrlgfcclzbidf6jnsq-ncurses-6.1/bin/tput
rmdir: failed to remove '/nix/store/5scfwj07hab52rzwc0vld1aa0jvm8mjc-ncurses-6.1-dev/bin': Directory not empty
Moving /nix/store/5scfwj07hab52rzwc0vld1aa0jvm8mjc-ncurses-6.1-dev/bin/tset to /nix/store/j5fwvjw7digisrbrlgfcclzbidf6jnsq-ncurses-6.1/bin/tset
rmdir: failed to remove '/nix/store/5scfwj07hab52rzwc0vld1aa0jvm8mjc-ncurses-6.1-dev/bin': Directory not empty
/nix/store/j5fwvjw7digisrbrlgfcclzbidf6jnsq-ncurses-6.1
```
