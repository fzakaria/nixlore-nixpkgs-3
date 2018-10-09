From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] net_snmp: fix CVE-2018-18065
Date: Tue, 09 Oct 2018 22:18:12 +0000
Message-ID: <48125.c428372606@nixpkgs.nixlore.dev>
In-Reply-To: <48125@nixpkgs.nixlore.dev>
References: <48125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48125#issuecomment-428372606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48125&attempt_id=68df1eb0-87d0-45fa-a51a-9c28ed6dc3d4)

Attempted: sbt, tinc, vdirsyncer

The following builds were skipped because they don't evaluate on x86_64-darwin: net_snmp, nixos-container

Partial log (click to expand)
```


error: aborting due to previous error

error: Could not compile `vdirsyncer-rustext`.

To learn more, run the command again with --verbose.
builder for '/nix/store/dwgkxizf17kmyl22abi0v5l1b4nldld1-vdirsyncer-0.17.0a3-native.drv' failed with exit code 101
cannot build derivation '/nix/store/bnhkihld6czaq1faw3d69sad06x5xi8z-vdirsyncer-0.17.0a3.drv': 1 dependencies couldn't be built
error: build of '/nix/store/bnhkihld6czaq1faw3d69sad06x5xi8z-vdirsyncer-0.17.0a3.drv' failed
```
