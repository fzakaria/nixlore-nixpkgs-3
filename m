From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freetds: 1.00.94 -> 1.00.97
Date: Fri, 07 Sep 2018 05:56:51 +0000
Message-ID: <46284.c419331475@nixpkgs.nixlore.dev>
In-Reply-To: <46284@nixpkgs.nixlore.dev>
References: <46284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46284#issuecomment-419331475
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46284&attempt_id=7da3ddbb-777f-4477-8f38-41c5f08b0943)

Attempted: freetds

Partial log (click to expand)
```
fi
make[2]: Leaving directory '/private/tmp/nix-build-freetds-1.00.97.drv-0/freetds-1.00.97'
make[1]: Leaving directory '/private/tmp/nix-build-freetds-1.00.97.drv-0/freetds-1.00.97'
post-installation fixup
gzipping man pages under /nix/store/rr4jwnyrj0lclgrl0i7dqvcakzl4w0gf-freetds-1.00.97/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rr4jwnyrj0lclgrl0i7dqvcakzl4w0gf-freetds-1.00.97/lib  /nix/store/rr4jwnyrj0lclgrl0i7dqvcakzl4w0gf-freetds-1.00.97/bin
patching script interpreter paths in /nix/store/rr4jwnyrj0lclgrl0i7dqvcakzl4w0gf-freetds-1.00.97
/nix/store/rr4jwnyrj0lclgrl0i7dqvcakzl4w0gf-freetds-1.00.97/bin/osql: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/rr4jwnyrj0lclgrl0i7dqvcakzl4w0gf-freetds-1.00.97
```
