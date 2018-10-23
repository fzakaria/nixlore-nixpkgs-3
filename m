From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libgnurl: 7.54.1 -> 7.61.1.
Date: Tue, 23 Oct 2018 20:25:47 +0000
Message-ID: <48792.c432405988@nixpkgs.nixlore.dev>
In-Reply-To: <48792@nixpkgs.nixlore.dev>
References: <48792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48792#issuecomment-432405988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48792&attempt_id=7e014487-70a2-4c7c-97c6-9781fcdae83a)

Attempted: gnunet

Partial log (click to expand)
```
shrinking /nix/store/xr9631hh1y2g8vcah08i65y79wyp41y8-gnunet-0.10.1/bin/gnunet-resolver
gzipping man pages under /nix/store/xr9631hh1y2g8vcah08i65y79wyp41y8-gnunet-0.10.1/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/xr9631hh1y2g8vcah08i65y79wyp41y8-gnunet-0.10.1/lib  /nix/store/xr9631hh1y2g8vcah08i65y79wyp41y8-gnunet-0.10.1/bin
patching script interpreter paths in /nix/store/xr9631hh1y2g8vcah08i65y79wyp41y8-gnunet-0.10.1
/nix/store/xr9631hh1y2g8vcah08i65y79wyp41y8-gnunet-0.10.1/bin/gnunet-download-manager.scm: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/xr9631hh1y2g8vcah08i65y79wyp41y8-gnunet-0.10.1/bin/gnunet-gns-proxy-setup-ca: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/xr9631hh1y2g8vcah08i65y79wyp41y8-gnunet-0.10.1/bin/gnunet-gns-import.sh: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/xr9631hh1y2g8vcah08i65y79wyp41y8-gnunet-0.10.1...
/nix/store/xr9631hh1y2g8vcah08i65y79wyp41y8-gnunet-0.10.1
```
