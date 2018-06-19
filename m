From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: 1.0.101 -> 1.0.102
Date: Tue, 19 Jun 2018 22:06:40 +0000
Message-ID: <42280.c398561685@nixpkgs.nixlore.dev>
In-Reply-To: <42280@nixpkgs.nixlore.dev>
References: <42280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42280#issuecomment-398561685
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42280&attempt_id=ae46ab4a-2b08-4c98-8460-5ac61a9f6bb5)

Attempted: debootstrap

Partial log (click to expand)
```
/nix/store/ddkpzgn5l48xxclws33pkk3s2577vjgp-debootstrap-1.0.102/bin/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/ddkpzgn5l48xxclws33pkk3s2577vjgp-debootstrap-1.0.102/share/debootstrap/debian/tests/fake/schroot-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/ddkpzgn5l48xxclws33pkk3s2577vjgp-debootstrap-1.0.102/share/debootstrap/debian/tests/fake/schroot-1.6.10-3: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/ddkpzgn5l48xxclws33pkk3s2577vjgp-debootstrap-1.0.102/share/debootstrap/debian/tests/fake/pbuilder-proposed: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/ddkpzgn5l48xxclws33pkk3s2577vjgp-debootstrap-1.0.102/share/debootstrap/debian/tests/fake/pbuilder-0.228.4-1: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
/nix/store/ddkpzgn5l48xxclws33pkk3s2577vjgp-debootstrap-1.0.102/share/debootstrap/debian/tests/debian-testing: interpreter directive changed from "/usr/bin/perl" to "/nix/store/ffzbcnc5yc57sqzkznfb5f9dixqvkxkv-perl-5.24.3/bin/perl"
/nix/store/ddkpzgn5l48xxclws33pkk3s2577vjgp-debootstrap-1.0.102/share/debootstrap/debian/rules: interpreter directive changed from " /usr/bin/make -f" to "/nix/store/3xrsm93wjp9zgc2yprba4g3x1wfr69v6-gnumake-4.2.1/bin/make -f"
/nix/store/ddkpzgn5l48xxclws33pkk3s2577vjgp-debootstrap-1.0.102/share/debootstrap/debootstrap: interpreter directive changed from "/bin/sh" to "/nix/store/23kq49wszxq7k41dqfk82q5vqwlq5sww-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/ddkpzgn5l48xxclws33pkk3s2577vjgp-debootstrap-1.0.102...
/nix/store/ddkpzgn5l48xxclws33pkk3s2577vjgp-debootstrap-1.0.102
```
