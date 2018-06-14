From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grantlee: 0.4.0 -> 0.5.1
Date: Thu, 14 Jun 2018 14:27:44 +0000
Message-ID: <42012.c397315738@nixpkgs.nixlore.dev>
In-Reply-To: <42012@nixpkgs.nixlore.dev>
References: <42012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42012#issuecomment-397315738
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42012&attempt_id=22f7b7cf-47de-485e-8806-dc58f623d188)

Attempted: grantlee

Partial log (click to expand)
```
-- Installing: /nix/store/8njla2srlgccx58nia1wyq31p9yzpdca-grantlee-0.5.1/include/grantlee/grantlee_gui_export.h
-- Installing: /nix/store/8njla2srlgccx58nia1wyq31p9yzpdca-grantlee-0.5.1/include/grantlee_textdocument.h
glibPreFixupPhase
post-installation fixup
strip is /nix/store/yyak5sjv68n9vdgnkd2cb5djk1l9sqj5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/8njla2srlgccx58nia1wyq31p9yzpdca-grantlee-0.5.1/lib
patching script interpreter paths in /nix/store/8njla2srlgccx58nia1wyq31p9yzpdca-grantlee-0.5.1
/nix/store/8njla2srlgccx58nia1wyq31p9yzpdca-grantlee-0.5.1/lib/libgrantlee_gui.0.5.1.dylib: fixing dylib
/nix/store/8njla2srlgccx58nia1wyq31p9yzpdca-grantlee-0.5.1/lib/libgrantlee_core.0.5.1.dylib: fixing dylib
/nix/store/8njla2srlgccx58nia1wyq31p9yzpdca-grantlee-0.5.1
```
