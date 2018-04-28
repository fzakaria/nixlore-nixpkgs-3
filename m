From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: include curl plugin by default
Date: Sat, 28 Apr 2018 19:40:37 +0000
Message-ID: <39506.c385200823@nixpkgs.nixlore.dev>
In-Reply-To: <39506@nixpkgs.nixlore.dev>
References: <39506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39506#issuecomment-385200823
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39506&attempt_id=87dc23ca-6dd9-4cfe-918d-dc6e55096a2d)

Attempted: curl, strongswan

Partial log (click to expand)
```
gzipping man pages under /nix/store/61jwr0w73pzqf4lhb4125nw6ldkiw1ps-strongswan-5.6.2/share/man/
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/61jwr0w73pzqf4lhb4125nw6ldkiw1ps-strongswan-5.6.2/lib  /nix/store/61jwr0w73pzqf4lhb4125nw6ldkiw1ps-strongswan-5.6.2/libexec  /nix/store/61jwr0w73pzqf4lhb4125nw6ldkiw1ps-strongswan-5.6.2/bin  /nix/store/61jwr0w73pzqf4lhb4125nw6ldkiw1ps-strongswan-5.6.2/sbin
patching script interpreter paths in /nix/store/61jwr0w73pzqf4lhb4125nw6ldkiw1ps-strongswan-5.6.2
/nix/store/61jwr0w73pzqf4lhb4125nw6ldkiw1ps-strongswan-5.6.2/libexec/ipsec/_updown: interpreter directive changed from "/bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/61jwr0w73pzqf4lhb4125nw6ldkiw1ps-strongswan-5.6.2/sbin/ipsec: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/61jwr0w73pzqf4lhb4125nw6ldkiw1ps-strongswan-5.6.2...
moving /nix/store/61jwr0w73pzqf4lhb4125nw6ldkiw1ps-strongswan-5.6.2/sbin/* to /nix/store/61jwr0w73pzqf4lhb4125nw6ldkiw1ps-strongswan-5.6.2/bin
/nix/store/0bh7i8xlw19vdz5yw66farn0ab92v189-curl-7.59.0-bin
/nix/store/61jwr0w73pzqf4lhb4125nw6ldkiw1ps-strongswan-5.6.2
```
