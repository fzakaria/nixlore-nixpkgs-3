From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.2.10 -> 2.2.11
Date: Tue, 06 Nov 2018 23:12:15 +0000
Message-ID: <49844.c436443625@nixpkgs.nixlore.dev>
In-Reply-To: <49844@nixpkgs.nixlore.dev>
References: <49844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49844#issuecomment-436443625
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49844&attempt_id=4de2e14e-b0d9-46bd-936b-75123291a8e8)

Attempted: gnupg

Partial log (click to expand)
```
shrinking /nix/store/ipglbqjp2p3k1yfzaggfgy1dgc7546dh-gnupg-2.2.11/bin/gpg-connect-agent
gzipping man pages under /nix/store/ipglbqjp2p3k1yfzaggfgy1dgc7546dh-gnupg-2.2.11/share/man/
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ipglbqjp2p3k1yfzaggfgy1dgc7546dh-gnupg-2.2.11/lib  /nix/store/ipglbqjp2p3k1yfzaggfgy1dgc7546dh-gnupg-2.2.11/libexec  /nix/store/ipglbqjp2p3k1yfzaggfgy1dgc7546dh-gnupg-2.2.11/bin  /nix/store/ipglbqjp2p3k1yfzaggfgy1dgc7546dh-gnupg-2.2.11/sbin
patching script interpreter paths in /nix/store/ipglbqjp2p3k1yfzaggfgy1dgc7546dh-gnupg-2.2.11
/nix/store/ipglbqjp2p3k1yfzaggfgy1dgc7546dh-gnupg-2.2.11/sbin/applygnupgdefaults: interpreter directive changed from "/bin/sh" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/sh"
/nix/store/ipglbqjp2p3k1yfzaggfgy1dgc7546dh-gnupg-2.2.11/sbin/addgnupghome: interpreter directive changed from "/bin/sh" to "/nix/store/n2hjbpkf4c0m48945ivxs3lmsczzw2rg-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ipglbqjp2p3k1yfzaggfgy1dgc7546dh-gnupg-2.2.11...
moving /nix/store/ipglbqjp2p3k1yfzaggfgy1dgc7546dh-gnupg-2.2.11/sbin/* to /nix/store/ipglbqjp2p3k1yfzaggfgy1dgc7546dh-gnupg-2.2.11/bin
/nix/store/ipglbqjp2p3k1yfzaggfgy1dgc7546dh-gnupg-2.2.11
```
