From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] thin-provisioning-tools: 0.7.5 -> 0.7.6, fix w/musl, enable parallel
Date: Tue, 15 May 2018 17:21:45 +0000
Message-ID: <40559.c389246304@nixpkgs.nixlore.dev>
In-Reply-To: <40559@nixpkgs.nixlore.dev>
References: <40559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40559#issuecomment-389246304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40559&attempt_id=530dd555-922c-4d70-a640-747993d5f85e)

Attempted: thin-provisioning-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dwbnix6al97bwc6s21s0sx3r7flffpcz-thin-provisioning-tools-0.7.6
shrinking /nix/store/dwbnix6al97bwc6s21s0sx3r7flffpcz-thin-provisioning-tools-0.7.6/sbin/pdata_tools
gzipping man pages under /nix/store/dwbnix6al97bwc6s21s0sx3r7flffpcz-thin-provisioning-tools-0.7.6/share/man/
strip is /nix/store/mgyvr3kil9qv0mywikpi0dbli061bpg4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dwbnix6al97bwc6s21s0sx3r7flffpcz-thin-provisioning-tools-0.7.6/sbin
patching script interpreter paths in /nix/store/dwbnix6al97bwc6s21s0sx3r7flffpcz-thin-provisioning-tools-0.7.6
checking for references to /build in /nix/store/dwbnix6al97bwc6s21s0sx3r7flffpcz-thin-provisioning-tools-0.7.6...
moving /nix/store/dwbnix6al97bwc6s21s0sx3r7flffpcz-thin-provisioning-tools-0.7.6/sbin/* to /nix/store/dwbnix6al97bwc6s21s0sx3r7flffpcz-thin-provisioning-tools-0.7.6/bin
/nix/store/dwbnix6al97bwc6s21s0sx3r7flffpcz-thin-provisioning-tools-0.7.6
```
