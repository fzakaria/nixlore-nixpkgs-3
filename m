From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dvd-vr: init at 0.9.7
Date: Mon, 19 Nov 2018 13:22:11 +0000
Message-ID: <50626.c439890625@nixpkgs.nixlore.dev>
In-Reply-To: <50626@nixpkgs.nixlore.dev>
References: <50626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50626#issuecomment-439890625
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50626&attempt_id=ae67272e-7a8e-46fb-aada-ceddc0dee98f)

Attempted: dvd-vr

Partial log (click to expand)
```
gzip -c man/dvd-vr.1 > /nix/store/a5mk2mzyafcxyv33kppc4vrh5b20byxs-dvd-vr-0.9.7/share/man/man1/dvd-vr.1.gz
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a5mk2mzyafcxyv33kppc4vrh5b20byxs-dvd-vr-0.9.7
shrinking /nix/store/a5mk2mzyafcxyv33kppc4vrh5b20byxs-dvd-vr-0.9.7/bin/dvd-vr
gzipping man pages under /nix/store/a5mk2mzyafcxyv33kppc4vrh5b20byxs-dvd-vr-0.9.7/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a5mk2mzyafcxyv33kppc4vrh5b20byxs-dvd-vr-0.9.7/bin
patching script interpreter paths in /nix/store/a5mk2mzyafcxyv33kppc4vrh5b20byxs-dvd-vr-0.9.7
checking for references to /build in /nix/store/a5mk2mzyafcxyv33kppc4vrh5b20byxs-dvd-vr-0.9.7...
/nix/store/a5mk2mzyafcxyv33kppc4vrh5b20byxs-dvd-vr-0.9.7
```
