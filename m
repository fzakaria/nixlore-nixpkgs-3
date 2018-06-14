From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nsd: 4.1.21 -> 4.1.22
Date: Thu, 14 Jun 2018 07:46:22 +0000
Message-ID: <41979.c397203399@nixpkgs.nixlore.dev>
In-Reply-To: <41979@nixpkgs.nixlore.dev>
References: <41979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41979#issuecomment-397203399
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41979&attempt_id=9b719337-b77f-4db0-a64a-6747ea1dc9d5)

Attempted: nsd

Partial log (click to expand)
```
shrinking /nix/store/jiin3mhripf4niqbwnrlhgmmq72ka0n9-nsd-4.1.22/sbin/nsd-checkconf
shrinking /nix/store/jiin3mhripf4niqbwnrlhgmmq72ka0n9-nsd-4.1.22/sbin/nsd
gzipping man pages under /nix/store/jiin3mhripf4niqbwnrlhgmmq72ka0n9-nsd-4.1.22/share/man/
strip is /nix/store/qg2agrqkf240s656d207zqhipl0bc2id-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jiin3mhripf4niqbwnrlhgmmq72ka0n9-nsd-4.1.22/sbin
patching script interpreter paths in /nix/store/jiin3mhripf4niqbwnrlhgmmq72ka0n9-nsd-4.1.22
/nix/store/jiin3mhripf4niqbwnrlhgmmq72ka0n9-nsd-4.1.22/sbin/nsd-control-setup: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/jiin3mhripf4niqbwnrlhgmmq72ka0n9-nsd-4.1.22...
moving /nix/store/jiin3mhripf4niqbwnrlhgmmq72ka0n9-nsd-4.1.22/sbin/* to /nix/store/jiin3mhripf4niqbwnrlhgmmq72ka0n9-nsd-4.1.22/bin
/nix/store/jiin3mhripf4niqbwnrlhgmmq72ka0n9-nsd-4.1.22
```
