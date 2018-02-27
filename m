From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.70 -> 1.00.80
Date: Tue, 27 Feb 2018 03:14:01 +0000
Message-ID: <35712.c368732981@nixpkgs.nixlore.dev>
In-Reply-To: <35712@nixpkgs.nixlore.dev>
References: <35712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35712#issuecomment-368732981
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35712&attempt_id=f61a6f98-adac-4b53-8ab6-a69df3822bcc)

Partial log (click to expand)
```
fi
make[2]: Leaving directory '/private/tmp/nix-build-freetds-1.00.80.drv-0/freetds-1.00.80'
make[1]: Leaving directory '/private/tmp/nix-build-freetds-1.00.80.drv-0/freetds-1.00.80'
post-installation fixup
gzipping man pages under /nix/store/3534hgdhhgxl01irhs11sa37afkdrlkp-freetds-1.00.80/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3534hgdhhgxl01irhs11sa37afkdrlkp-freetds-1.00.80/lib  /nix/store/3534hgdhhgxl01irhs11sa37afkdrlkp-freetds-1.00.80/bin
patching script interpreter paths in /nix/store/3534hgdhhgxl01irhs11sa37afkdrlkp-freetds-1.00.80
/nix/store/3534hgdhhgxl01irhs11sa37afkdrlkp-freetds-1.00.80/bin/osql: interpreter directive changed from " /bin/sh" to "/nix/store/pkjmwq7sqrvjg7cjiph6hq0khsmfl6p8-bash-4.4-p12/bin/sh"
/nix/store/3534hgdhhgxl01irhs11sa37afkdrlkp-freetds-1.00.80
```
