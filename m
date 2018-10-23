From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: 0.0.20181007 -> 0.0.20181018
Date: Tue, 23 Oct 2018 09:46:21 +0000
Message-ID: <48866.c432177238@nixpkgs.nixlore.dev>
In-Reply-To: <48866@nixpkgs.nixlore.dev>
References: <48866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48866#issuecomment-432177238
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48866&attempt_id=183af2c5-41aa-4242-99d5-c740c8d5d026)

Attempted: wireguard-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/j3qspxibaksjq1vj375lmcmv7vywzglv-wireguard-tools-0.0.20181018
shrinking /nix/store/j3qspxibaksjq1vj375lmcmv7vywzglv-wireguard-tools-0.0.20181018/bin/wg
gzipping man pages under /nix/store/j3qspxibaksjq1vj375lmcmv7vywzglv-wireguard-tools-0.0.20181018/share/man/
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/j3qspxibaksjq1vj375lmcmv7vywzglv-wireguard-tools-0.0.20181018/lib  /nix/store/j3qspxibaksjq1vj375lmcmv7vywzglv-wireguard-tools-0.0.20181018/bin
patching script interpreter paths in /nix/store/j3qspxibaksjq1vj375lmcmv7vywzglv-wireguard-tools-0.0.20181018
/nix/store/j3qspxibaksjq1vj375lmcmv7vywzglv-wireguard-tools-0.0.20181018/bin/wg-quick: interpreter directive changed from "/bin/bash" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/j3qspxibaksjq1vj375lmcmv7vywzglv-wireguard-tools-0.0.20181018...
/nix/store/j3qspxibaksjq1vj375lmcmv7vywzglv-wireguard-tools-0.0.20181018
```
