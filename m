From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_systemd:_patch_to_make_LXC_work,_see_https://gi?= =?utf-8?q?thub.com/lxc/lxc/issue=E2=80=A6?=
Date: Mon, 26 Mar 2018 12:47:18 +0000
Message-ID: <37862.c376153363@nixpkgs.nixlore.dev>
In-Reply-To: <37862@nixpkgs.nixlore.dev>
References: <37862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37862#issuecomment-376153363
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37862&attempt_id=dc1369c0-4587-4560-a9a1-8f9d91731b20)

Attempted: systemd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/822w5cl6zyaycvpbjg0jfv1c0ams3z64-systemd-237-man
gzipping man pages under /nix/store/822w5cl6zyaycvpbjg0jfv1c0ams3z64-systemd-237-man/share/man/
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/822w5cl6zyaycvpbjg0jfv1c0ams3z64-systemd-237-man
checking for references to /tmp/nix-build-systemd-237.drv-0 in /nix/store/822w5cl6zyaycvpbjg0jfv1c0ams3z64-systemd-237-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/gzvzrdbgr708y9nbjldm3snnr2l7c831-systemd-237-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/gzvzrdbgr708y9nbjldm3snnr2l7c831-systemd-237-dev/lib 
patching script interpreter paths in /nix/store/gzvzrdbgr708y9nbjldm3snnr2l7c831-systemd-237-dev
checking for references to /tmp/nix-build-systemd-237.drv-0 in /nix/store/gzvzrdbgr708y9nbjldm3snnr2l7c831-systemd-237-dev...
```
