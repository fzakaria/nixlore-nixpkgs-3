From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/64] Staging next
Date: Sat, 04 Aug 2018 21:14:55 +0000
Message-ID: <44447.c410478040@nixpkgs.nixlore.dev>
In-Reply-To: <44447@nixpkgs.nixlore.dev>
References: <44447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44447#issuecomment-410478040
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44447&attempt_id=2e98dde8-56f8-46ed-9e23-7e24dbeaa657)

Attempted: file, glib, hydra, libuv, mesa_drivers, paprefs, pulseaudio, wxGTK30

The following builds were skipped because they don't evaluate on x86_64-linux: darwin.objc4

Partial log (click to expand)
```
shrinking /nix/store/0qwxnzc674vzkwym5skdkksjbf74fxvx-wxwidgets-3.0.4/lib/libwx_gtk2u_qa-3.0.so.0.4.0
shrinking /nix/store/0qwxnzc674vzkwym5skdkksjbf74fxvx-wxwidgets-3.0.4/lib/libwx_gtk2u_ribbon-3.0.so.0.4.0
shrinking /nix/store/0qwxnzc674vzkwym5skdkksjbf74fxvx-wxwidgets-3.0.4/lib/libwx_gtk2u_stc-3.0.so.0.4.0
shrinking /nix/store/0qwxnzc674vzkwym5skdkksjbf74fxvx-wxwidgets-3.0.4/lib/libwx_gtk2u_gl-3.0.so.0.4.0
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0qwxnzc674vzkwym5skdkksjbf74fxvx-wxwidgets-3.0.4/lib  /nix/store/0qwxnzc674vzkwym5skdkksjbf74fxvx-wxwidgets-3.0.4/bin
patching script interpreter paths in /nix/store/0qwxnzc674vzkwym5skdkksjbf74fxvx-wxwidgets-3.0.4
/nix/store/0qwxnzc674vzkwym5skdkksjbf74fxvx-wxwidgets-3.0.4/lib/wx/config/gtk2-unicode-3.0: interpreter directive changed from "/bin/sh" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/0qwxnzc674vzkwym5skdkksjbf74fxvx-wxwidgets-3.0.4...
error: build of '/nix/store/1bir9yv4lvbvak1h93f4rdlrpscq55h4-paprefs-1.0.drv' failed
```
