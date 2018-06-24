From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dialog: 1.3-20171209 -> 1.3-20180621
Date: Sun, 24 Jun 2018 09:50:01 +0000
Message-ID: <42512.c399743769@nixpkgs.nixlore.dev>
In-Reply-To: <42512@nixpkgs.nixlore.dev>
References: <42512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42512#issuecomment-399743769
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42512&attempt_id=5412f6d0-7edc-4801-99ad-234c283ff468)

Attempted: dialog

Partial log (click to expand)
```
made install
mkdir -p /nix/store/fm0k912d2gqk12538g7ib28vs43w4q8w-dialog-1.3-20180621/lib
linking /nix/store/fm0k912d2gqk12538g7ib28vs43w4q8w-dialog-1.3-20180621/lib/libdialog.a
ar -cr /nix/store/fm0k912d2gqk12538g7ib28vs43w4q8w-dialog-1.3-20180621/lib/libdialog.a trace.o rc.o calendar.o fselect.o timebox.o buildlist.o rangebox.o treeview.o formbox.o guage.o pause.o prgbox.o progressbox.o tailbox.o mixedform.o mixedgauge.o argv.o arrows.o buttons.o checklist.o columns.o dlg_keys.o editbox.o help.o inputbox.o inputstr.o menubox.o mouse.o mousewget.o msgbox.o textbox.o ttysize.o ui_getc.o util.o version.o yesno.o
post-installation fixup
gzipping man pages under /nix/store/fm0k912d2gqk12538g7ib28vs43w4q8w-dialog-1.3-20180621/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/fm0k912d2gqk12538g7ib28vs43w4q8w-dialog-1.3-20180621/lib  /nix/store/fm0k912d2gqk12538g7ib28vs43w4q8w-dialog-1.3-20180621/bin
patching script interpreter paths in /nix/store/fm0k912d2gqk12538g7ib28vs43w4q8w-dialog-1.3-20180621
/nix/store/fm0k912d2gqk12538g7ib28vs43w4q8w-dialog-1.3-20180621
```
