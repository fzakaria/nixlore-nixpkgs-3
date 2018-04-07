From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.70 -> 1.00.80
Date: Sat, 07 Apr 2018 17:42:26 +0000
Message-ID: <38561.c379486754@nixpkgs.nixlore.dev>
In-Reply-To: <38561@nixpkgs.nixlore.dev>
References: <38561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38561#issuecomment-379486754
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38561&attempt_id=a49a937d-0d65-4c54-86a3-50c2fc525198)

Attempted: freetds

Partial log (click to expand)
```
fi
make[2]: Leaving directory '/private/tmp/nix-build-freetds-1.00.80.drv-0/freetds-1.00.80'
make[1]: Leaving directory '/private/tmp/nix-build-freetds-1.00.80.drv-0/freetds-1.00.80'
post-installation fixup
gzipping man pages under /nix/store/jjzin77q64smyaf30ij1y3i4jkglk35n-freetds-1.00.80/share/man/
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/jjzin77q64smyaf30ij1y3i4jkglk35n-freetds-1.00.80/lib  /nix/store/jjzin77q64smyaf30ij1y3i4jkglk35n-freetds-1.00.80/bin
patching script interpreter paths in /nix/store/jjzin77q64smyaf30ij1y3i4jkglk35n-freetds-1.00.80
/nix/store/jjzin77q64smyaf30ij1y3i4jkglk35n-freetds-1.00.80/bin/osql: interpreter directive changed from " /bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/jjzin77q64smyaf30ij1y3i4jkglk35n-freetds-1.00.80
```
