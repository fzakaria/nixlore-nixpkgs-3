From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openshot-qt: 2.4.2 -> 2.4.3
Date: Wed, 03 Oct 2018 12:25:19 +0000
Message-ID: <47745.c426618245@nixpkgs.nixlore.dev>
In-Reply-To: <47745@nixpkgs.nixlore.dev>
References: <47745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47745#issuecomment-426618245
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47745&attempt_id=0fa0dfe1-ab02-406c-9a34-495db363d9c5)

Attempted: openshot-qt

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/pwny633jfxhfvsbmr639kkb23bfabrpf-openshot-qt-2.4.3
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pwny633jfxhfvsbmr639kkb23bfabrpf-openshot-qt-2.4.3/lib  /nix/store/pwny633jfxhfvsbmr639kkb23bfabrpf-openshot-qt-2.4.3/bin
patching script interpreter paths in /nix/store/pwny633jfxhfvsbmr639kkb23bfabrpf-openshot-qt-2.4.3
/nix/store/pwny633jfxhfvsbmr639kkb23bfabrpf-openshot-qt-2.4.3/lib/python3.6/site-packages/openshot_qt/language/generate_translations.py: interpreter directive changed from "/usr/bin/python3" to "/nix/store/0cymph4p1781g26ihhldnz74wzi0m2y0-python3-3.6.6/bin/python3"
/nix/store/pwny633jfxhfvsbmr639kkb23bfabrpf-openshot-qt-2.4.3/lib/python3.6/site-packages/openshot_qt/language/show_translations.py: interpreter directive changed from "/usr/bin/python3" to "/nix/store/0cymph4p1781g26ihhldnz74wzi0m2y0-python3-3.6.6/bin/python3"
/nix/store/pwny633jfxhfvsbmr639kkb23bfabrpf-openshot-qt-2.4.3/lib/python3.6/site-packages/openshot_qt/language/test_translations.py: interpreter directive changed from "/usr/bin/python3" to "/nix/store/0cymph4p1781g26ihhldnz74wzi0m2y0-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/pwny633jfxhfvsbmr639kkb23bfabrpf-openshot-qt-2.4.3...
wrapping `/nix/store/pwny633jfxhfvsbmr639kkb23bfabrpf-openshot-qt-2.4.3/bin/.openshot-qt-wrapped'...
postPatchMkspecs
```
