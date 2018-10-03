From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] thermald: 1.7.2 -> 1.8
Date: Wed, 03 Oct 2018 08:41:19 +0000
Message-ID: <47717.c426557018@nixpkgs.nixlore.dev>
In-Reply-To: <47717@nixpkgs.nixlore.dev>
References: <47717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47717#issuecomment-426557018
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47717&attempt_id=5f172bd5-cd80-4f99-8be9-a17d1c5ce572)

Attempted: thermald

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mzbll3hfqqmil9zfs8552kyjplhpx88n-thermald-1.8
shrinking /nix/store/mzbll3hfqqmil9zfs8552kyjplhpx88n-thermald-1.8/sbin/thermald
gzipping man pages under /nix/store/mzbll3hfqqmil9zfs8552kyjplhpx88n-thermald-1.8/share/man/
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mzbll3hfqqmil9zfs8552kyjplhpx88n-thermald-1.8/sbin
patching script interpreter paths in /nix/store/mzbll3hfqqmil9zfs8552kyjplhpx88n-thermald-1.8
checking for references to /build in /nix/store/mzbll3hfqqmil9zfs8552kyjplhpx88n-thermald-1.8...
moving /nix/store/mzbll3hfqqmil9zfs8552kyjplhpx88n-thermald-1.8/sbin/* to /nix/store/mzbll3hfqqmil9zfs8552kyjplhpx88n-thermald-1.8/bin
/nix/store/mzbll3hfqqmil9zfs8552kyjplhpx88n-thermald-1.8
```
