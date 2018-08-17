From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.91 -> 1.00.94
Date: Fri, 17 Aug 2018 10:28:57 +0000
Message-ID: <45234.c413824883@nixpkgs.nixlore.dev>
In-Reply-To: <45234@nixpkgs.nixlore.dev>
References: <45234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45234#issuecomment-413824883
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45234&attempt_id=405d01b5-6ee5-4c09-8292-4c2a4d64d52e)

Attempted: freetds

Partial log (click to expand)
```
fi
make[2]: Leaving directory '/private/tmp/nix-build-freetds-1.00.94.drv-0/freetds-1.00.94'
make[1]: Leaving directory '/private/tmp/nix-build-freetds-1.00.94.drv-0/freetds-1.00.94'
post-installation fixup
gzipping man pages under /nix/store/0syrikgmv7mykiwjrjgfdqv6b3y01san-freetds-1.00.94/share/man/
strip is /nix/store/251fvx4mx9q4zarbca5cciasmn66p668-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0syrikgmv7mykiwjrjgfdqv6b3y01san-freetds-1.00.94/lib  /nix/store/0syrikgmv7mykiwjrjgfdqv6b3y01san-freetds-1.00.94/bin
patching script interpreter paths in /nix/store/0syrikgmv7mykiwjrjgfdqv6b3y01san-freetds-1.00.94
/nix/store/0syrikgmv7mykiwjrjgfdqv6b3y01san-freetds-1.00.94/bin/osql: interpreter directive changed from " /bin/sh" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh"
/nix/store/0syrikgmv7mykiwjrjgfdqv6b3y01san-freetds-1.00.94
```
