From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openisns: 0.98 -> 0.99
Date: Sat, 27 Oct 2018 10:20:12 +0000
Message-ID: <49209.c433608661@nixpkgs.nixlore.dev>
In-Reply-To: <49209@nixpkgs.nixlore.dev>
References: <49209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49209#issuecomment-433608661
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49209&attempt_id=3e2dd445-e835-4f4b-9b63-6a54fb3c05ad)

Attempted: openiscsi

Partial log (click to expand)
```
shrinking /nix/store/ddrlcdpl75gqmbjilczpm7rvmy7gkc0z-open-iscsi-2.0-873-4c1f2d9/sbin/iscsiadm
shrinking /nix/store/ddrlcdpl75gqmbjilczpm7rvmy7gkc0z-open-iscsi-2.0-873-4c1f2d9/sbin/iscsid
gzipping man pages under /nix/store/ddrlcdpl75gqmbjilczpm7rvmy7gkc0z-open-iscsi-2.0-873-4c1f2d9/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ddrlcdpl75gqmbjilczpm7rvmy7gkc0z-open-iscsi-2.0-873-4c1f2d9/sbin
patching script interpreter paths in /nix/store/ddrlcdpl75gqmbjilczpm7rvmy7gkc0z-open-iscsi-2.0-873-4c1f2d9
/nix/store/ddrlcdpl75gqmbjilczpm7rvmy7gkc0z-open-iscsi-2.0-873-4c1f2d9/sbin/iscsi_discovery: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/ddrlcdpl75gqmbjilczpm7rvmy7gkc0z-open-iscsi-2.0-873-4c1f2d9...
moving /nix/store/ddrlcdpl75gqmbjilczpm7rvmy7gkc0z-open-iscsi-2.0-873-4c1f2d9/sbin/* to /nix/store/ddrlcdpl75gqmbjilczpm7rvmy7gkc0z-open-iscsi-2.0-873-4c1f2d9/bin
/nix/store/ddrlcdpl75gqmbjilczpm7rvmy7gkc0z-open-iscsi-2.0-873-4c1f2d9
```
