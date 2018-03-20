From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua52Packages.luacheck: 0.20.0 -> 0.21.2
Date: Tue, 20 Mar 2018 23:44:36 +0000
Message-ID: <37502.c374794952@nixpkgs.nixlore.dev>
In-Reply-To: <37502@nixpkgs.nixlore.dev>
References: <37502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37502#issuecomment-374794952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37502&attempt_id=0ab8a321-9229-42e4-bc62-6d282f911baf)

Attempted: lua52Packages.luacheck

Partial log (click to expand)
```
Please ensure that /nix/store/3s6nmkvhbdmd5wlbcrx8k9as4j9dajgd-lua5.2-luacheck-0.21.2/bin is in PATH.
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/3s6nmkvhbdmd5wlbcrx8k9as4j9dajgd-lua5.2-luacheck-0.21.2
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/3s6nmkvhbdmd5wlbcrx8k9as4j9dajgd-lua5.2-luacheck-0.21.2/bin
patching script interpreter paths in /nix/store/3s6nmkvhbdmd5wlbcrx8k9as4j9dajgd-lua5.2-luacheck-0.21.2
/nix/store/3s6nmkvhbdmd5wlbcrx8k9as4j9dajgd-lua5.2-luacheck-0.21.2/bin/luacheck.lua: interpreter directive changed from "/usr/bin/env lua" to "/nix/store/xm233v9nb7khxpgbsc2n8my9zpsfy261-lua-5.2.3/bin/lua"
/nix/store/3s6nmkvhbdmd5wlbcrx8k9as4j9dajgd-lua5.2-luacheck-0.21.2/bin/luacheck: interpreter directive changed from "/bin/sh" to "/nix/store/3gg2p6n4kv2f0lsxd41f5iz1ivkbzyzr-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/3s6nmkvhbdmd5wlbcrx8k9as4j9dajgd-lua5.2-luacheck-0.21.2...
/nix/store/3s6nmkvhbdmd5wlbcrx8k9as4j9dajgd-lua5.2-luacheck-0.21.2
```
