From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [17.09] batman-adv 2017.4
Date: Wed, 17 Jan 2018 04:15:21 +0000
Message-ID: <33965.r89324725@nixpkgs.nixlore.dev>
In-Reply-To: <33965@nixpkgs.nixlore.dev>
References: <33965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33965#pullrequestreview-89324725
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: aarch64-linux

```
shrinking RPATHs of ELF executables and libraries in /nix/store/jjm5bdq45j37adv0dx20vjavrqnn562r-alfred-2017.4
shrinking /nix/store/jjm5bdq45j37adv0dx20vjavrqnn562r-alfred-2017.4/sbin/alfred
shrinking /nix/store/jjm5bdq45j37adv0dx20vjavrqnn562r-alfred-2017.4/sbin/alfred-gpsd
shrinking /nix/store/jjm5bdq45j37adv0dx20vjavrqnn562r-alfred-2017.4/sbin/batadv-vis
gzipping man pages under /nix/store/jjm5bdq45j37adv0dx20vjavrqnn562r-alfred-2017.4/share/man/
stripping (with flags -S) in /nix/store/jjm5bdq45j37adv0dx20vjavrqnn562r-alfred-2017.4/sbin
patching script interpreter paths in /nix/store/jjm5bdq45j37adv0dx20vjavrqnn562r-alfred-2017.4
checking for references to /build in /nix/store/jjm5bdq45j37adv0dx20vjavrqnn562r-alfred-2017.4...
moving /nix/store/jjm5bdq45j37adv0dx20vjavrqnn562r-alfred-2017.4/sbin/* to /nix/store/jjm5bdq45j37adv0dx20vjavrqnn562r-alfred-2017.4/bin
error: build of '/nix/store/35qyf83d5v3438jywg6casp64m33g2y6-batman-adv-2017.4-4.14.13.drv', '/nix/store/506fzl819k4maj1kgzr1xlc9am6gpbpc-batman-adv-2017.4-4.9.76.drv', '/nix/store/pdyb377s9b905id91cxj6pnschbdac9j-batman-adv-2017.4-4.4.111.drv' failed
```
