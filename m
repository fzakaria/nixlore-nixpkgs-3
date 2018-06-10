From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] gnupg: 2.2.6 -> 2.2.8
Date: Sun, 10 Jun 2018 21:26:31 +0000
Message-ID: <41809.c396083366@nixpkgs.nixlore.dev>
In-Reply-To: <41809@nixpkgs.nixlore.dev>
References: <41809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41809#issuecomment-396083366
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41809&attempt_id=3b78cfe1-986e-4049-bd28-96dc651aba17)

Attempted: gnupg

Partial log (click to expand)
```
make[1]: Leaving directory '/private/tmp/nix-build-gnupg-2.2.8.drv-0/gnupg-2.2.8'
post-installation fixup
gzipping man pages under /nix/store/rdgzy0x4np25qxx7pbbabryyslm26d37-gnupg-2.2.8/share/man/
strip is /nix/store/wpnjl52wixb6jln26c9n3mfwq63pv8g4-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/rdgzy0x4np25qxx7pbbabryyslm26d37-gnupg-2.2.8/lib  /nix/store/rdgzy0x4np25qxx7pbbabryyslm26d37-gnupg-2.2.8/libexec  /nix/store/rdgzy0x4np25qxx7pbbabryyslm26d37-gnupg-2.2.8/bin  /nix/store/rdgzy0x4np25qxx7pbbabryyslm26d37-gnupg-2.2.8/sbin
patching script interpreter paths in /nix/store/rdgzy0x4np25qxx7pbbabryyslm26d37-gnupg-2.2.8
/nix/store/rdgzy0x4np25qxx7pbbabryyslm26d37-gnupg-2.2.8/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/rjglqbbmg27dwwyyqsnn62jcz6qwxkli-bash-4.4-p12/bin/sh"
/nix/store/rdgzy0x4np25qxx7pbbabryyslm26d37-gnupg-2.2.8/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/rjglqbbmg27dwwyyqsnn62jcz6qwxkli-bash-4.4-p12/bin/sh"
moving /nix/store/rdgzy0x4np25qxx7pbbabryyslm26d37-gnupg-2.2.8/sbin/* to /nix/store/rdgzy0x4np25qxx7pbbabryyslm26d37-gnupg-2.2.8/bin
/nix/store/rdgzy0x4np25qxx7pbbabryyslm26d37-gnupg-2.2.8
```
