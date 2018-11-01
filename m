From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libid3tag: patch CVE-2017-11550 and CVE-2017-11551
Date: Thu, 01 Nov 2018 13:33:21 +0000
Message-ID: <49585.c435042188@nixpkgs.nixlore.dev>
In-Reply-To: <49585@nixpkgs.nixlore.dev>
References: <49585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49585#issuecomment-435042188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49585&attempt_id=53133523-a622-4328-a1c2-bf25c806e1c4)

Attempted: libid3tag, minidlna

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/krsjr7ri7nrxslm3gs7bm52451nv1yz6-minidlna-1.2.1
shrinking /nix/store/krsjr7ri7nrxslm3gs7bm52451nv1yz6-minidlna-1.2.1/sbin/minidlnad
gzipping man pages under /nix/store/krsjr7ri7nrxslm3gs7bm52451nv1yz6-minidlna-1.2.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/krsjr7ri7nrxslm3gs7bm52451nv1yz6-minidlna-1.2.1/sbin
patching script interpreter paths in /nix/store/krsjr7ri7nrxslm3gs7bm52451nv1yz6-minidlna-1.2.1
checking for references to /build in /nix/store/krsjr7ri7nrxslm3gs7bm52451nv1yz6-minidlna-1.2.1...
moving /nix/store/krsjr7ri7nrxslm3gs7bm52451nv1yz6-minidlna-1.2.1/sbin/* to /nix/store/krsjr7ri7nrxslm3gs7bm52451nv1yz6-minidlna-1.2.1/bin
/nix/store/k49j5cwihrmkkhl9izscbwin2agijqcp-libid3tag-0.15.1b
/nix/store/krsjr7ri7nrxslm3gs7bm52451nv1yz6-minidlna-1.2.1
```
