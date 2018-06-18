From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: 3.2.2 -> 3.2.8
Date: Mon, 18 Jun 2018 15:20:16 +0000
Message-ID: <42164.c398091590@nixpkgs.nixlore.dev>
In-Reply-To: <42164@nixpkgs.nixlore.dev>
References: <42164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42164#issuecomment-398091590
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42164&attempt_id=3349a2c0-6f05-42a2-9e87-bc84754774b1)

Attempted: osquery

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4r8zwdmbdiqmi1r4i27ila0mwp7kjak7-osquery-3.2.8
shrinking /nix/store/4r8zwdmbdiqmi1r4i27ila0mwp7kjak7-osquery-3.2.8/bin/osqueryd
shrinking /nix/store/4r8zwdmbdiqmi1r4i27ila0mwp7kjak7-osquery-3.2.8/bin/osqueryi
strip is /nix/store/4mf2xm9p32lzrim927yk92xhx35yaz62-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4r8zwdmbdiqmi1r4i27ila0mwp7kjak7-osquery-3.2.8/bin
patching script interpreter paths in /nix/store/4r8zwdmbdiqmi1r4i27ila0mwp7kjak7-osquery-3.2.8
/nix/store/4r8zwdmbdiqmi1r4i27ila0mwp7kjak7-osquery-3.2.8/etc/init.d/osqueryd: interpreter directive changed from "/bin/sh" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/4r8zwdmbdiqmi1r4i27ila0mwp7kjak7-osquery-3.2.8...
/nix/store/4r8zwdmbdiqmi1r4i27ila0mwp7kjak7-osquery-3.2.8
```
