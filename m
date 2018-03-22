From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ircdHybrid: 8.2.21 -> 8.2.22
Date: Thu, 22 Mar 2018 20:58:07 +0000
Message-ID: <37652.c375455246@nixpkgs.nixlore.dev>
In-Reply-To: <37652@nixpkgs.nixlore.dev>
References: <37652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37652#issuecomment-375455246
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37652&attempt_id=95b32ca0-bb59-44bb-8822-003479c0d0ec)

Attempted: ircdHybrid

Partial log (click to expand)
```
/nix/store/s28xb9v7xf6axvf4a3av2mnczws2hsdg-coreutils-8.29/bin/install -c -d /nix/store/7wlqha8nkxfs64pa09lhfz8wc10iqgd2-ircd-hybrid-8.2.22/var/run
make[2]: Leaving directory '/private/tmp/nix-build-ircd-hybrid-8.2.22.drv-0/ircd-hybrid-8.2.22'
make[1]: Leaving directory '/private/tmp/nix-build-ircd-hybrid-8.2.22.drv-0/ircd-hybrid-8.2.22'
postinstall
post-installation fixup
gzipping man pages under /nix/store/7wlqha8nkxfs64pa09lhfz8wc10iqgd2-ircd-hybrid-8.2.22/share/man/
strip is /nix/store/vb6mgjqgd9h11nbv60fvrp1ls9nxck2y-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7wlqha8nkxfs64pa09lhfz8wc10iqgd2-ircd-hybrid-8.2.22/lib  /nix/store/7wlqha8nkxfs64pa09lhfz8wc10iqgd2-ircd-hybrid-8.2.22/bin
patching script interpreter paths in /nix/store/7wlqha8nkxfs64pa09lhfz8wc10iqgd2-ircd-hybrid-8.2.22
/nix/store/7wlqha8nkxfs64pa09lhfz8wc10iqgd2-ircd-hybrid-8.2.22
```
