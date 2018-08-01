From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocserv: init at 0.12.1
Date: Wed, 01 Aug 2018 19:29:27 +0000
Message-ID: <42871.c409693739@nixpkgs.nixlore.dev>
In-Reply-To: <42871@nixpkgs.nixlore.dev>
References: <42871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42871#issuecomment-409693739
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42871&attempt_id=0c5af089-3d5d-45ac-a367-65d2d81f43df)

Attempted: ocserv

Partial log (click to expand)
```
shrinking /nix/store/vhc53a86qlvvrw9vyj090v1s7lmw8lgi-ocserv-0.12.1/bin/occtl
shrinking /nix/store/vhc53a86qlvvrw9vyj090v1s7lmw8lgi-ocserv-0.12.1/sbin/ocserv
gzipping man pages under /nix/store/vhc53a86qlvvrw9vyj090v1s7lmw8lgi-ocserv-0.12.1/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vhc53a86qlvvrw9vyj090v1s7lmw8lgi-ocserv-0.12.1/bin  /nix/store/vhc53a86qlvvrw9vyj090v1s7lmw8lgi-ocserv-0.12.1/sbin 
patching script interpreter paths in /nix/store/vhc53a86qlvvrw9vyj090v1s7lmw8lgi-ocserv-0.12.1
/nix/store/vhc53a86qlvvrw9vyj090v1s7lmw8lgi-ocserv-0.12.1/bin/ocserv-fw: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /tmp/nix-build-ocserv-0.12.1.drv-0 in /nix/store/vhc53a86qlvvrw9vyj090v1s7lmw8lgi-ocserv-0.12.1...
moving /nix/store/vhc53a86qlvvrw9vyj090v1s7lmw8lgi-ocserv-0.12.1/sbin/* to /nix/store/vhc53a86qlvvrw9vyj090v1s7lmw8lgi-ocserv-0.12.1/bin
/nix/store/vhc53a86qlvvrw9vyj090v1s7lmw8lgi-ocserv-0.12.1
```
