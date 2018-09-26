From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coq: 8.8.1 -> 8.8.2
Date: Wed, 26 Sep 2018 10:30:58 +0000
Message-ID: <47388.c424666758@nixpkgs.nixlore.dev>
In-Reply-To: <47388@nixpkgs.nixlore.dev>
References: <47388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47388#issuecomment-424666758
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47388&attempt_id=c6b1137e-d699-4a50-93b9-5843c5513c00)

Attempted: coq

Partial log (click to expand)
```
  ide/minilib.cmi ide/utils/configwin_messages.cmi ide/utils/configwin_ihm.cmi ide/utils/configwin.cmi ide/tags.cmi ide/wg_Notebook.cmi ide/config_lexer.cmi ide/utf8_convert.cmi ide/preferences.cmi ide/serialize.cmi ide/xml_lexer.cmi ide/xml_parser.cmi ide/xml_printer.cmi ide/serialize.cmi ide/richpp.cmi vernac/topfmt.cmi ide/xmlprotocol.cmi ide/ideutils.cmi ide/coq.cmi ide/coq_lex.cmi ide/sentence.cmi ide/gtk_parsing.cmi ide/wg_Segment.cmi ide/wg_ProofView.cmi ide/wg_MessageView.cmi ide/wg_RoutedMessageViews.cmi ide/wg_Detachable.cmi ide/wg_Find.cmi ide/wg_Completion.cmi ide/wg_ScriptView.cmi ide/coq_commands.cmi ide/fileOps.cmi ide/document.cmi ide/coqOps.cmi ide/wg_Command.cmi ide/session.cmi ide/coqide_ui.cmi ide/nanoPG.cmi ide/coqide.cmi
./install.sh "/nix/store/61ll0yy1fd9wyfwrivy6c60nswkp3rdl-coq-8.8.2/lib/coq" ide/ide.cmxa ide/ide.a
install -m 644 META.coq "/nix/store/61ll0yy1fd9wyfwrivy6c60nswkp3rdl-coq-8.8.2/lib/coq"/META
make[1]: Leaving directory '/private/tmp/nix-build-coq-8.8.2.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/61ll0yy1fd9wyfwrivy6c60nswkp3rdl-coq-8.8.2/share/man/
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/61ll0yy1fd9wyfwrivy6c60nswkp3rdl-coq-8.8.2/lib  /nix/store/61ll0yy1fd9wyfwrivy6c60nswkp3rdl-coq-8.8.2/bin
patching script interpreter paths in /nix/store/61ll0yy1fd9wyfwrivy6c60nswkp3rdl-coq-8.8.2
/nix/store/61ll0yy1fd9wyfwrivy6c60nswkp3rdl-coq-8.8.2
```
