From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Haproxy 1.8.9
Date: Fri, 08 Jun 2018 21:33:09 +0000
Message-ID: <41466.c395897171@nixpkgs.nixlore.dev>
In-Reply-To: <41466@nixpkgs.nixlore.dev>
References: <41466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41466#issuecomment-395897171
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41466&attempt_id=87241223-b5c8-476b-ad48-62c26c2b731e)

Attempted: haproxy

Partial log (click to expand)
```
        install -m 644 doc/$x.txt "/nix/store/38rmfgbsbzszszv8hcj3cjg7mlxj87ax-haproxy-1.8.9/doc/haproxy" ; \
done
post-installation fixup
moving /nix/store/38rmfgbsbzszszv8hcj3cjg7mlxj87ax-haproxy-1.8.9/doc to /nix/store/38rmfgbsbzszszv8hcj3cjg7mlxj87ax-haproxy-1.8.9/share/doc
gzipping man pages under /nix/store/38rmfgbsbzszszv8hcj3cjg7mlxj87ax-haproxy-1.8.9/share/man/
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/38rmfgbsbzszszv8hcj3cjg7mlxj87ax-haproxy-1.8.9/sbin
patching script interpreter paths in /nix/store/38rmfgbsbzszszv8hcj3cjg7mlxj87ax-haproxy-1.8.9
moving /nix/store/38rmfgbsbzszszv8hcj3cjg7mlxj87ax-haproxy-1.8.9/sbin/* to /nix/store/38rmfgbsbzszszv8hcj3cjg7mlxj87ax-haproxy-1.8.9/bin
/nix/store/38rmfgbsbzszszv8hcj3cjg7mlxj87ax-haproxy-1.8.9
```
