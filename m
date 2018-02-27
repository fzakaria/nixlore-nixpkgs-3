From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librep: 0.92.6 -> 0.92.7
Date: Tue, 27 Feb 2018 06:06:55 +0000
Message-ID: <35804.c368758244@nixpkgs.nixlore.dev>
In-Reply-To: <35804@nixpkgs.nixlore.dev>
References: <35804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35804#issuecomment-368758244
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35804&attempt_id=b2e67e6e-23bb-46c7-b71d-7abe148fcc63)

Partial log (click to expand)
```
shrinking /nix/store/j8w8qap04d5l61gwdpv62g5d6yvg6blj-librep-0.92.7/bin/repdoc
shrinking /nix/store/j8w8qap04d5l61gwdpv62g5d6yvg6blj-librep-0.92.7/bin/rep
gzipping man pages under /nix/store/j8w8qap04d5l61gwdpv62g5d6yvg6blj-librep-0.92.7/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/j8w8qap04d5l61gwdpv62g5d6yvg6blj-librep-0.92.7/lib  /nix/store/j8w8qap04d5l61gwdpv62g5d6yvg6blj-librep-0.92.7/bin
patching script interpreter paths in /nix/store/j8w8qap04d5l61gwdpv62g5d6yvg6blj-librep-0.92.7
/nix/store/j8w8qap04d5l61gwdpv62g5d6yvg6blj-librep-0.92.7/lib/rep/install-aliases: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/j8w8qap04d5l61gwdpv62g5d6yvg6blj-librep-0.92.7/lib/rep/emulate-gnu-tar: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/j8w8qap04d5l61gwdpv62g5d6yvg6blj-librep-0.92.7...
/nix/store/j8w8qap04d5l61gwdpv62g5d6yvg6blj-librep-0.92.7
```
