From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libaom: 0.1.0 -> 1.0.0
Date: Tue, 03 Jul 2018 22:42:58 +0000
Message-ID: <42954.c402312623@nixpkgs.nixlore.dev>
In-Reply-To: <42954@nixpkgs.nixlore.dev>
References: <42954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42954#issuecomment-402312623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42954&attempt_id=582ed486-dfb4-4424-a422-f6e94b0c5358)

Attempted: libaom

Partial log (click to expand)
```
-- Installing: /nix/store/5sjxhxd179vax3g5f5r9hvy6am501isd-libaom-1.0.0/bin/aomenc
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5sjxhxd179vax3g5f5r9hvy6am501isd-libaom-1.0.0
shrinking /nix/store/5sjxhxd179vax3g5f5r9hvy6am501isd-libaom-1.0.0/bin/aomenc
shrinking /nix/store/5sjxhxd179vax3g5f5r9hvy6am501isd-libaom-1.0.0/bin/aomdec
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5sjxhxd179vax3g5f5r9hvy6am501isd-libaom-1.0.0/lib  /nix/store/5sjxhxd179vax3g5f5r9hvy6am501isd-libaom-1.0.0/bin
patching script interpreter paths in /nix/store/5sjxhxd179vax3g5f5r9hvy6am501isd-libaom-1.0.0
checking for references to /build in /nix/store/5sjxhxd179vax3g5f5r9hvy6am501isd-libaom-1.0.0...
/nix/store/5sjxhxd179vax3g5f5r9hvy6am501isd-libaom-1.0.0
```
