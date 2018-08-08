From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsixel: 1.8.1 -> 1.8.2
Date: Wed, 08 Aug 2018 20:56:49 +0000
Message-ID: <44758.c411549643@nixpkgs.nixlore.dev>
In-Reply-To: <44758@nixpkgs.nixlore.dev>
References: <44758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44758#issuecomment-411549643
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44758&attempt_id=1f04c2e9-66ee-431e-9b20-954d6225a34c)

Attempted: libsixel

Partial log (click to expand)
```
shrinking /nix/store/mdna7m8vhir1cdv6lq8hvyvra9ipvlf1-libsixel-1.8.2/bin/sixel2png
shrinking /nix/store/mdna7m8vhir1cdv6lq8hvyvra9ipvlf1-libsixel-1.8.2/bin/img2sixel
shrinking /nix/store/mdna7m8vhir1cdv6lq8hvyvra9ipvlf1-libsixel-1.8.2/lib/libsixel.so.1.0.6
/nix/store/mdna7m8vhir1cdv6lq8hvyvra9ipvlf1-libsixel-1.8.2
gzipping man pages under /nix/store/mdna7m8vhir1cdv6lq8hvyvra9ipvlf1-libsixel-1.8.2/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mdna7m8vhir1cdv6lq8hvyvra9ipvlf1-libsixel-1.8.2/lib  /nix/store/mdna7m8vhir1cdv6lq8hvyvra9ipvlf1-libsixel-1.8.2/bin
patching script interpreter paths in /nix/store/mdna7m8vhir1cdv6lq8hvyvra9ipvlf1-libsixel-1.8.2
/nix/store/mdna7m8vhir1cdv6lq8hvyvra9ipvlf1-libsixel-1.8.2/bin/libsixel-config: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/mdna7m8vhir1cdv6lq8hvyvra9ipvlf1-libsixel-1.8.2...
```
