From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geoclue2: 2.4.12 -> 2.5.1
Date: Fri, 30 Nov 2018 22:29:51 +0000
Message-ID: <48438.c443359128@nixpkgs.nixlore.dev>
In-Reply-To: <48438@nixpkgs.nixlore.dev>
References: <48438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48438#issuecomment-443359128
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48438&attempt_id=3c1923cc-8a18-4cd8-8d35-6cb6852703f4)

Attempted: geoclue2

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0gdyk7k9v389k9f39vjypdgwygm4d25h-geoclue-2.5.1-dev
strip is /nix/store/6s8dkfj3irwv52cap2hd9k7gaddklfs1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0gdyk7k9v389k9f39vjypdgwygm4d25h-geoclue-2.5.1-dev/lib
patching script interpreter paths in /nix/store/0gdyk7k9v389k9f39vjypdgwygm4d25h-geoclue-2.5.1-dev
checking for references to /build/ in /nix/store/0gdyk7k9v389k9f39vjypdgwygm4d25h-geoclue-2.5.1-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/52a3vkic10rkmfw59fvl6q9fp7ynngzr-geoclue-2.5.1-devdoc
strip is /nix/store/6s8dkfj3irwv52cap2hd9k7gaddklfs1-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/52a3vkic10rkmfw59fvl6q9fp7ynngzr-geoclue-2.5.1-devdoc
checking for references to /build/ in /nix/store/52a3vkic10rkmfw59fvl6q9fp7ynngzr-geoclue-2.5.1-devdoc...
/nix/store/lw4hjijkin0c99hmnlq642i7jd7zj5y0-geoclue-2.5.1
```
