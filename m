From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireguard-tools: 0.0.20180918 -> 0.0.20180925
Date: Wed, 03 Oct 2018 05:15:26 +0000
Message-ID: <47703.c426514154@nixpkgs.nixlore.dev>
In-Reply-To: <47703@nixpkgs.nixlore.dev>
References: <47703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47703#issuecomment-426514154
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47703&attempt_id=9a26cd9a-7b3d-44d5-9f72-c130f714f7d3)

Attempted: wireguard-tools

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9rn1vxxdadj5ip6cdmxiyzby6l24gx1h-wireguard-tools-0.0.20180925
shrinking /nix/store/9rn1vxxdadj5ip6cdmxiyzby6l24gx1h-wireguard-tools-0.0.20180925/bin/wg
gzipping man pages under /nix/store/9rn1vxxdadj5ip6cdmxiyzby6l24gx1h-wireguard-tools-0.0.20180925/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9rn1vxxdadj5ip6cdmxiyzby6l24gx1h-wireguard-tools-0.0.20180925/lib  /nix/store/9rn1vxxdadj5ip6cdmxiyzby6l24gx1h-wireguard-tools-0.0.20180925/bin
patching script interpreter paths in /nix/store/9rn1vxxdadj5ip6cdmxiyzby6l24gx1h-wireguard-tools-0.0.20180925
/nix/store/9rn1vxxdadj5ip6cdmxiyzby6l24gx1h-wireguard-tools-0.0.20180925/bin/wg-quick: interpreter directive changed from "/bin/bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/9rn1vxxdadj5ip6cdmxiyzby6l24gx1h-wireguard-tools-0.0.20180925...
/nix/store/9rn1vxxdadj5ip6cdmxiyzby6l24gx1h-wireguard-tools-0.0.20180925
```
