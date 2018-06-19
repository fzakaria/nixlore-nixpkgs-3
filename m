From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfortivpn: 1.7.0 -> 1.7.1
Date: Tue, 19 Jun 2018 11:02:08 +0000
Message-ID: <42222.c398360200@nixpkgs.nixlore.dev>
In-Reply-To: <42222@nixpkgs.nixlore.dev>
References: <42222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42222#issuecomment-398360200
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42222&attempt_id=b4db723b-8b19-40cf-a82b-d710688eafae)

Attempted: openfortivpn

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/k2laciwzbwn4nr59sj62nnnnjyirk799-openfortivpn-1.7.1
shrinking /nix/store/k2laciwzbwn4nr59sj62nnnnjyirk799-openfortivpn-1.7.1/bin/openfortivpn
gzipping man pages under /nix/store/k2laciwzbwn4nr59sj62nnnnjyirk799-openfortivpn-1.7.1/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k2laciwzbwn4nr59sj62nnnnjyirk799-openfortivpn-1.7.1/bin
patching script interpreter paths in /nix/store/k2laciwzbwn4nr59sj62nnnnjyirk799-openfortivpn-1.7.1
checking for references to /build in /nix/store/k2laciwzbwn4nr59sj62nnnnjyirk799-openfortivpn-1.7.1...
/nix/store/k2laciwzbwn4nr59sj62nnnnjyirk799-openfortivpn-1.7.1
```
