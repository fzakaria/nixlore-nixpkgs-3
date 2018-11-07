From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lollypop-portal: drop
Date: Wed, 07 Nov 2018 22:06:59 +0000
Message-ID: <49889.c436795329@nixpkgs.nixlore.dev>
In-Reply-To: <49889@nixpkgs.nixlore.dev>
References: <49889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49889#issuecomment-436795329
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49889&attempt_id=10ae2f8b-c259-422f-aa2e-fde471f55ed6)

Attempted: lollypop

Partial log (click to expand)
```
Wrapping program /nix/store/qr1cc8hivmxwn83zslbywbibqa9nps57-lollypop-0.9.611/bin/lollypop-cli
Wrapping program /nix/store/qr1cc8hivmxwn83zslbywbibqa9nps57-lollypop-0.9.611/libexec/lollypop-sp
shrinking RPATHs of ELF executables and libraries in /nix/store/qr1cc8hivmxwn83zslbywbibqa9nps57-lollypop-0.9.611
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/qr1cc8hivmxwn83zslbywbibqa9nps57-lollypop-0.9.611/lib  /nix/store/qr1cc8hivmxwn83zslbywbibqa9nps57-lollypop-0.9.611/libexec  /nix/store/qr1cc8hivmxwn83zslbywbibqa9nps57-lollypop-0.9.611/bin
patching script interpreter paths in /nix/store/qr1cc8hivmxwn83zslbywbibqa9nps57-lollypop-0.9.611
checking for references to /build in /nix/store/qr1cc8hivmxwn83zslbywbibqa9nps57-lollypop-0.9.611...
wrapping `/nix/store/qr1cc8hivmxwn83zslbywbibqa9nps57-lollypop-0.9.611/bin/.lollypop-cli-wrapped'...
wrapping `/nix/store/qr1cc8hivmxwn83zslbywbibqa9nps57-lollypop-0.9.611/bin/.lollypop-wrapped'...
/nix/store/qr1cc8hivmxwn83zslbywbibqa9nps57-lollypop-0.9.611
```
