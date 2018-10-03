From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nauty: 26r10 -> 26r11
Date: Wed, 03 Oct 2018 13:08:32 +0000
Message-ID: <47754.c426630983@nixpkgs.nixlore.dev>
In-Reply-To: <47754@nixpkgs.nixlore.dev>
References: <47754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47754#issuecomment-426630983
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47754&attempt_id=d042d0f7-832d-4e67-90a4-b7f7b7d4c017)

Attempted: nauty

Partial log (click to expand)
```
shrinking /nix/store/a2zrdljm5ixr687pdba63xqmj1iyf2d7-nauty-26r11/bin/converseg
shrinking /nix/store/a2zrdljm5ixr687pdba63xqmj1iyf2d7-nauty-26r11/bin/genspecialg
shrinking /nix/store/a2zrdljm5ixr687pdba63xqmj1iyf2d7-nauty-26r11/bin/genbgL
shrinking /nix/store/a2zrdljm5ixr687pdba63xqmj1iyf2d7-nauty-26r11/bin/shortg
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a2zrdljm5ixr687pdba63xqmj1iyf2d7-nauty-26r11/bin
patching script interpreter paths in /nix/store/a2zrdljm5ixr687pdba63xqmj1iyf2d7-nauty-26r11
/nix/store/a2zrdljm5ixr687pdba63xqmj1iyf2d7-nauty-26r11/bin/configure: interpreter directive changed from " /bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/a2zrdljm5ixr687pdba63xqmj1iyf2d7-nauty-26r11...
/nix/store/a2zrdljm5ixr687pdba63xqmj1iyf2d7-nauty-26r11
```
