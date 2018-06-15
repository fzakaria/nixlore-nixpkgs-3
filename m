From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptsetup: 1.7.5 -> 2.0.2
Date: Fri, 15 Jun 2018 23:39:23 +0000
Message-ID: <38382.c397767577@nixpkgs.nixlore.dev>
In-Reply-To: <38382@nixpkgs.nixlore.dev>
References: <38382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38382#issuecomment-397767577
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38382&attempt_id=9b9bf661-4ba9-4741-9b00-068d31e40105)

Attempted: cryptsetup

Partial log (click to expand)
```
shrinking /nix/store/8l6lwrli072c86d7aa1pksf4j2dgywp5-cryptsetup-2.0.2/sbin/veritysetup
shrinking /nix/store/8l6lwrli072c86d7aa1pksf4j2dgywp5-cryptsetup-2.0.2/sbin/integritysetup
shrinking /nix/store/8l6lwrli072c86d7aa1pksf4j2dgywp5-cryptsetup-2.0.2/sbin/cryptsetup-reencrypt
gzipping man pages under /nix/store/8l6lwrli072c86d7aa1pksf4j2dgywp5-cryptsetup-2.0.2/share/man/
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8l6lwrli072c86d7aa1pksf4j2dgywp5-cryptsetup-2.0.2/lib  /nix/store/8l6lwrli072c86d7aa1pksf4j2dgywp5-cryptsetup-2.0.2/sbin
patching script interpreter paths in /nix/store/8l6lwrli072c86d7aa1pksf4j2dgywp5-cryptsetup-2.0.2
checking for references to /build in /nix/store/8l6lwrli072c86d7aa1pksf4j2dgywp5-cryptsetup-2.0.2...
moving /nix/store/8l6lwrli072c86d7aa1pksf4j2dgywp5-cryptsetup-2.0.2/sbin/* to /nix/store/8l6lwrli072c86d7aa1pksf4j2dgywp5-cryptsetup-2.0.2/bin
/nix/store/8l6lwrli072c86d7aa1pksf4j2dgywp5-cryptsetup-2.0.2
```
