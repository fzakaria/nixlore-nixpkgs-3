From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wireguard-go: init at 0.0.20180514
Date: Sat, 19 May 2018 09:02:32 +0000
Message-ID: <40758.c390391148@nixpkgs.nixlore.dev>
In-Reply-To: <40758@nixpkgs.nixlore.dev>
References: <40758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40758#issuecomment-390391148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40758&attempt_id=6a04fb50-9805-4754-a707-6dd24d3b100d)

Attempted: wireguard-go

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/y966mhl0ag69cdc2szxc0ky2xp892r98-wireguard-go-0.0.20180514-bin/bin
patching script interpreter paths in /nix/store/y966mhl0ag69cdc2szxc0ky2xp892r98-wireguard-go-0.0.20180514-bin
checking for references to /build in /nix/store/y966mhl0ag69cdc2szxc0ky2xp892r98-wireguard-go-0.0.20180514-bin...
shrinking RPATHs of ELF executables and libraries in /nix/store/w8xv0lh682ajyiwaadpa84hk4inqvn8r-wireguard-go-0.0.20180514
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/w8xv0lh682ajyiwaadpa84hk4inqvn8r-wireguard-go-0.0.20180514
/nix/store/w8xv0lh682ajyiwaadpa84hk4inqvn8r-wireguard-go-0.0.20180514/share/go/src/wireguard-go/tests/netns.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/w8xv0lh682ajyiwaadpa84hk4inqvn8r-wireguard-go-0.0.20180514/share/go/src/wireguard-go/generate-vendor.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/w8xv0lh682ajyiwaadpa84hk4inqvn8r-wireguard-go-0.0.20180514...
/nix/store/y966mhl0ag69cdc2szxc0ky2xp892r98-wireguard-go-0.0.20180514-bin
```
