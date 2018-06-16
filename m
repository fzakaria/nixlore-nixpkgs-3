From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lollypop: init at 0.9.514
Date: Sat, 16 Jun 2018 01:55:42 +0000
Message-ID: <42083.c397778571@nixpkgs.nixlore.dev>
In-Reply-To: <42083@nixpkgs.nixlore.dev>
References: <42083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42083#issuecomment-397778571
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42083&attempt_id=328cea82-a69b-4e0a-b8f6-625d6955a94c)

Attempted: lollypop

Partial log (click to expand)
```
Wrapping program /nix/store/4ky1rfmklb0njzkyss4hc4w9qds3j8sr-lollypop-0.9.514/bin/lollypop-cli
Wrapping program /nix/store/4ky1rfmklb0njzkyss4hc4w9qds3j8sr-lollypop-0.9.514/libexec/lollypop-sp
shrinking RPATHs of ELF executables and libraries in /nix/store/4ky1rfmklb0njzkyss4hc4w9qds3j8sr-lollypop-0.9.514
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4ky1rfmklb0njzkyss4hc4w9qds3j8sr-lollypop-0.9.514/lib  /nix/store/4ky1rfmklb0njzkyss4hc4w9qds3j8sr-lollypop-0.9.514/libexec  /nix/store/4ky1rfmklb0njzkyss4hc4w9qds3j8sr-lollypop-0.9.514/bin
patching script interpreter paths in /nix/store/4ky1rfmklb0njzkyss4hc4w9qds3j8sr-lollypop-0.9.514
checking for references to /build in /nix/store/4ky1rfmklb0njzkyss4hc4w9qds3j8sr-lollypop-0.9.514...
wrapping `/nix/store/4ky1rfmklb0njzkyss4hc4w9qds3j8sr-lollypop-0.9.514/bin/.lollypop-wrapped'...
wrapping `/nix/store/4ky1rfmklb0njzkyss4hc4w9qds3j8sr-lollypop-0.9.514/bin/.lollypop-cli-wrapped'...
/nix/store/4ky1rfmklb0njzkyss4hc4w9qds3j8sr-lollypop-0.9.514
```
