From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq_8_9: init at 8.9+beta1
Date: Sun, 04 Nov 2018 07:12:18 +0000
Message-ID: <49639.c435647563@nixpkgs.nixlore.dev>
In-Reply-To: <49639@nixpkgs.nixlore.dev>
References: <49639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49639#issuecomment-435647563
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49639&attempt_id=23fb379d-63e3-4148-88a7-5a799471db8d)

Attempted: coq_8_9

Partial log (click to expand)
```
  ide/minilib.cmi ide/configwin_messages.cmi ide/configwin_ihm.cmi ide/configwin.cmi ide/tags.cmi ide/wg_Notebook.cmi ide/config_lexer.cmi ide/utf8_convert.cmi ide/preferences.cmi vernac/topfmt.cmi ide/ideutils.cmi ide/coq.cmi ide/coq_lex.cmi ide/sentence.cmi ide/gtk_parsing.cmi ide/wg_Segment.cmi ide/wg_ProofView.cmi ide/wg_MessageView.cmi ide/wg_RoutedMessageViews.cmi ide/wg_Detachable.cmi ide/wg_Find.cmi ide/wg_Completion.cmi ide/wg_ScriptView.cmi ide/coq_commands.cmi ide/fileOps.cmi ide/document.cmi ide/coqOps.cmi ide/wg_Command.cmi ide/session.cmi ide/coqide_ui.cmi ide/nanoPG.cmi ide/coqide.cmi
./install.sh "/nix/store/3wls14alazl364zb7c0nfk3vz3xvng1s-coq-8.9+beta1/lib/coq" ide/ide.cmxa ide/ide.a
install -m 644 META.coq "/nix/store/3wls14alazl364zb7c0nfk3vz3xvng1s-coq-8.9+beta1/lib/coq"/META
make[1]: Leaving directory '/private/tmp/nix-build-coq-8.9+beta1.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/3wls14alazl364zb7c0nfk3vz3xvng1s-coq-8.9+beta1/share/man/
strip is /nix/store/g5r4apl0za012ffs6ladinwa5w0m1l3k-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/3wls14alazl364zb7c0nfk3vz3xvng1s-coq-8.9+beta1/lib  /nix/store/3wls14alazl364zb7c0nfk3vz3xvng1s-coq-8.9+beta1/bin
patching script interpreter paths in /nix/store/3wls14alazl364zb7c0nfk3vz3xvng1s-coq-8.9+beta1
/nix/store/3wls14alazl364zb7c0nfk3vz3xvng1s-coq-8.9+beta1
```
