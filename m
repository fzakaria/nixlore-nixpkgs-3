From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.camlp5: 7.05 -> 7.06
Date: Thu, 23 Aug 2018 18:09:29 +0000
Message-ID: <45326.c415515501@nixpkgs.nixlore.dev>
In-Reply-To: <45326@nixpkgs.nixlore.dev>
References: <45326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45326#issuecomment-415515501
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45326&attempt_id=de001fc5-f644-46fe-910b-0b4f542d2809)

Attempted: coq

Partial log (click to expand)
```
  ide/minilib.cmi ide/utils/configwin_messages.cmi ide/utils/configwin_ihm.cmi ide/utils/configwin.cmi ide/tags.cmi ide/wg_Notebook.cmi ide/config_lexer.cmi ide/utf8_convert.cmi ide/preferences.cmi ide/serialize.cmi ide/xml_lexer.cmi ide/xml_parser.cmi ide/xml_printer.cmi ide/serialize.cmi ide/richpp.cmi vernac/topfmt.cmi ide/xmlprotocol.cmi ide/ideutils.cmi ide/coq.cmi ide/coq_lex.cmi ide/sentence.cmi ide/gtk_parsing.cmi ide/wg_Segment.cmi ide/wg_ProofView.cmi ide/wg_MessageView.cmi ide/wg_RoutedMessageViews.cmi ide/wg_Detachable.cmi ide/wg_Find.cmi ide/wg_Completion.cmi ide/wg_ScriptView.cmi ide/coq_commands.cmi ide/fileOps.cmi ide/document.cmi ide/coqOps.cmi ide/wg_Command.cmi ide/session.cmi ide/coqide_ui.cmi ide/nanoPG.cmi ide/coqide.cmi
./install.sh "/nix/store/zdfaw53b76bjmri8dqnn30jffzmpyacd-coq-8.8.1/lib/coq" ide/ide.cmxa ide/ide.a
install -m 644 META.coq "/nix/store/zdfaw53b76bjmri8dqnn30jffzmpyacd-coq-8.8.1/lib/coq"/META
make[1]: Leaving directory '/private/tmp/nix-build-coq-8.8.1.drv-0/source'
post-installation fixup
gzipping man pages under /nix/store/zdfaw53b76bjmri8dqnn30jffzmpyacd-coq-8.8.1/share/man/
/nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip is /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip
stripping (with command /nix/store/5im29qx9rni3w8l3j8i2yr22sin55kxv-cctools-binutils-darwin/bin/strip and flags -S) in /nix/store/zdfaw53b76bjmri8dqnn30jffzmpyacd-coq-8.8.1/lib  /nix/store/zdfaw53b76bjmri8dqnn30jffzmpyacd-coq-8.8.1/bin
patching script interpreter paths in /nix/store/zdfaw53b76bjmri8dqnn30jffzmpyacd-coq-8.8.1
/nix/store/zdfaw53b76bjmri8dqnn30jffzmpyacd-coq-8.8.1
```
