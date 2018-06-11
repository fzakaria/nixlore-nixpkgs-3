From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uim: 1.8.6-20180501-git -> 1.8.8
Date: Mon, 11 Jun 2018 16:55:26 +0000
Message-ID: <41850.c396311628@nixpkgs.nixlore.dev>
In-Reply-To: <41850@nixpkgs.nixlore.dev>
References: <41850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41850#issuecomment-396311628
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41850&attempt_id=0c560760-0257-4ad4-8c3c-b90fcf094b85)

Attempted: uim

Partial log (click to expand)
```
shrinking /nix/store/zng5lgaz13z2alpmrkmsn8cdkxcmica4-uim-1.8.8/lib/uim/plugin/libuim-xkb.so
shrinking /nix/store/zng5lgaz13z2alpmrkmsn8cdkxcmica4-uim-1.8.8/lib/libgcroots.so.0.1.0
shrinking /nix/store/zng5lgaz13z2alpmrkmsn8cdkxcmica4-uim-1.8.8/lib/gtk-3.0/3.0.0/immodules/im-uim.so
shrinking /nix/store/zng5lgaz13z2alpmrkmsn8cdkxcmica4-uim-1.8.8/lib/libuim.so.8.0.0
gzipping man pages under /nix/store/zng5lgaz13z2alpmrkmsn8cdkxcmica4-uim-1.8.8/share/man/
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zng5lgaz13z2alpmrkmsn8cdkxcmica4-uim-1.8.8/lib  /nix/store/zng5lgaz13z2alpmrkmsn8cdkxcmica4-uim-1.8.8/libexec  /nix/store/zng5lgaz13z2alpmrkmsn8cdkxcmica4-uim-1.8.8/bin
patching script interpreter paths in /nix/store/zng5lgaz13z2alpmrkmsn8cdkxcmica4-uim-1.8.8
/nix/store/zng5lgaz13z2alpmrkmsn8cdkxcmica4-uim-1.8.8/bin/uim-m17nlib-relink-icons: interpreter directive changed from "/bin/sh" to "/nix/store/qckzjk3406va7h6s40cy9s75z2w715rq-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/zng5lgaz13z2alpmrkmsn8cdkxcmica4-uim-1.8.8...
```
