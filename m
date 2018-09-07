From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hebcal: 4.13 -> 4.14
Date: Fri, 07 Sep 2018 03:09:14 +0000
Message-ID: <46269.c419308157@nixpkgs.nixlore.dev>
In-Reply-To: <46269@nixpkgs.nixlore.dev>
References: <46269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46269#issuecomment-419308157
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46269&attempt_id=f2e1971f-c1a0-4692-8f0a-e94b8452db53)

Attempted: hebcal

Partial log (click to expand)
```
 /nix/store/zkfqg7icazgz0kj7rff6zdfbcf3v79sa-coreutils-8.29/bin/install -c -m 644 hebcal.1 '/nix/store/lxrybbhxz4jqz9xxdys3k9m732d5ilgl-hebcal-4.14/share/man/man1'
make[3]: Leaving directory '/private/tmp/nix-build-hebcal-4.14.drv-0/source'
make[2]: Leaving directory '/private/tmp/nix-build-hebcal-4.14.drv-0/source'
make[1]: Leaving directory '/private/tmp/nix-build-hebcal-4.14.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/lxrybbhxz4jqz9xxdys3k9m732d5ilgl-hebcal-4.14/share/man/
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/lxrybbhxz4jqz9xxdys3k9m732d5ilgl-hebcal-4.14/bin
patching script interpreter paths in /nix/store/lxrybbhxz4jqz9xxdys3k9m732d5ilgl-hebcal-4.14
/nix/store/lxrybbhxz4jqz9xxdys3k9m732d5ilgl-hebcal-4.14
```
