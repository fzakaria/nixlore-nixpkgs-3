From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bison: 3.0.5 -> 3.1
Date: Fri, 31 Aug 2018 06:53:58 +0000
Message-ID: <45843.c417570170@nixpkgs.nixlore.dev>
In-Reply-To: <45843@nixpkgs.nixlore.dev>
References: <45843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45843#issuecomment-417570170
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45843&attempt_id=9aa57c6a-7c6f-4269-b747-f791bdf63b17)

Attempted: bison

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/if9p6xw1wi7i73x34n4q6zgm75qr3xzp-bison-3.1
shrinking /nix/store/if9p6xw1wi7i73x34n4q6zgm75qr3xzp-bison-3.1/bin/bison
gzipping man pages under /nix/store/if9p6xw1wi7i73x34n4q6zgm75qr3xzp-bison-3.1/share/man/
strip is /nix/store/yhwkh3jp46c9i26lwrl1gvk25aycbzr9-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/if9p6xw1wi7i73x34n4q6zgm75qr3xzp-bison-3.1/lib  /nix/store/if9p6xw1wi7i73x34n4q6zgm75qr3xzp-bison-3.1/bin
patching script interpreter paths in /nix/store/if9p6xw1wi7i73x34n4q6zgm75qr3xzp-bison-3.1
/nix/store/if9p6xw1wi7i73x34n4q6zgm75qr3xzp-bison-3.1/bin/yacc: interpreter directive changed from " /bin/sh" to "/nix/store/dx260fqkgclv12lkdqjzzh5w3wp4nhid-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/if9p6xw1wi7i73x34n4q6zgm75qr3xzp-bison-3.1...
/nix/store/if9p6xw1wi7i73x34n4q6zgm75qr3xzp-bison-3.1
```
