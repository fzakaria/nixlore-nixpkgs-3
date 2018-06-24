From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dialog: 1.3-20171209 -> 1.3-20180621
Date: Sun, 24 Jun 2018 09:11:35 +0000
Message-ID: <42512.c399741636@nixpkgs.nixlore.dev>
In-Reply-To: <42512@nixpkgs.nixlore.dev>
References: <42512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42512#issuecomment-399741636
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42512&attempt_id=5527917e-1b8e-4f6e-a885-8d1e00e9d11a)

Attempted: dialog

Partial log (click to expand)
```
ar -cr /nix/store/vswwv2bgfrkw77zdx1fsgbxj11vw639m-dialog-1.3-20180621/lib/libdialog.a trace.o rc.o calendar.o fselect.o timebox.o buildlist.o rangebox.o treeview.o formbox.o guage.o pause.o prgbox.o progressbox.o tailbox.o mixedform.o mixedgauge.o argv.o arrows.o buttons.o checklist.o columns.o dlg_keys.o editbox.o help.o inputbox.o inputstr.o menubox.o mouse.o mousewget.o msgbox.o textbox.o ttysize.o ui_getc.o util.o version.o yesno.o
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/vswwv2bgfrkw77zdx1fsgbxj11vw639m-dialog-1.3-20180621
shrinking /nix/store/vswwv2bgfrkw77zdx1fsgbxj11vw639m-dialog-1.3-20180621/bin/dialog
gzipping man pages under /nix/store/vswwv2bgfrkw77zdx1fsgbxj11vw639m-dialog-1.3-20180621/share/man/
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/vswwv2bgfrkw77zdx1fsgbxj11vw639m-dialog-1.3-20180621/lib  /nix/store/vswwv2bgfrkw77zdx1fsgbxj11vw639m-dialog-1.3-20180621/bin
patching script interpreter paths in /nix/store/vswwv2bgfrkw77zdx1fsgbxj11vw639m-dialog-1.3-20180621
checking for references to /build in /nix/store/vswwv2bgfrkw77zdx1fsgbxj11vw639m-dialog-1.3-20180621...
/nix/store/vswwv2bgfrkw77zdx1fsgbxj11vw639m-dialog-1.3-20180621
```
