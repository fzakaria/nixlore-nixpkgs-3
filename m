From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.94 -> 1.00.104
Date: Tue, 16 Oct 2018 05:59:53 +0000
Message-ID: <48520.c430111125@nixpkgs.nixlore.dev>
In-Reply-To: <48520@nixpkgs.nixlore.dev>
References: <48520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48520#issuecomment-430111125
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48520&attempt_id=a4590470-2d30-4bbc-aa8a-f16dd40085cd)

Attempted: freetds

Partial log (click to expand)
```
fi
make[2]: Leaving directory '/private/tmp/nix-build-freetds-1.00.104.drv-0/freetds-1.00.104'
make[1]: Leaving directory '/private/tmp/nix-build-freetds-1.00.104.drv-0/freetds-1.00.104'
post-installation fixup
gzipping man pages under /nix/store/axhfbszd84fwss0d25zv3jgrw6adjh40-freetds-1.00.104/share/man/
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/axhfbszd84fwss0d25zv3jgrw6adjh40-freetds-1.00.104/lib  /nix/store/axhfbszd84fwss0d25zv3jgrw6adjh40-freetds-1.00.104/bin
patching script interpreter paths in /nix/store/axhfbszd84fwss0d25zv3jgrw6adjh40-freetds-1.00.104
/nix/store/axhfbszd84fwss0d25zv3jgrw6adjh40-freetds-1.00.104/bin/osql: interpreter directive changed from " /bin/sh" to "/nix/store/frkmk9zf3vdkdbh05hlhln8j17srj8fx-bash-4.4-p23/bin/sh"
/nix/store/axhfbszd84fwss0d25zv3jgrw6adjh40-freetds-1.00.104
```
