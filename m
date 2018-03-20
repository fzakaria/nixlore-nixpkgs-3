From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.kpmcore: 3.0.3 -> 3.3.0
Date: Tue, 20 Mar 2018 16:03:34 +0000
Message-ID: <37458.c374654277@nixpkgs.nixlore.dev>
In-Reply-To: <37458@nixpkgs.nixlore.dev>
References: <37458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37458#issuecomment-374654277
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37458&attempt_id=0945478a-c5a8-434d-b9ca-1fead9c7e126)

Attempted: libsForQt5.kpmcore

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/z34gcr39abz254a8snxmlv9j4kz14c2i-kpmcore-3.3.0
shrinking /nix/store/z34gcr39abz254a8snxmlv9j4kz14c2i-kpmcore-3.3.0/lib/libkpmcore.so.3.3.0
shrinking /nix/store/z34gcr39abz254a8snxmlv9j4kz14c2i-kpmcore-3.3.0/lib/qt-5.10/plugins/libpmlibpartedbackendplugin.so
shrinking /nix/store/z34gcr39abz254a8snxmlv9j4kz14c2i-kpmcore-3.3.0/lib/qt-5.10/plugins/libpmdummybackendplugin.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/z34gcr39abz254a8snxmlv9j4kz14c2i-kpmcore-3.3.0/lib
patching script interpreter paths in /nix/store/z34gcr39abz254a8snxmlv9j4kz14c2i-kpmcore-3.3.0
checking for references to /tmp/nix-build-kpmcore-3.3.0.drv-0 in /nix/store/z34gcr39abz254a8snxmlv9j4kz14c2i-kpmcore-3.3.0...
postPatchMkspecs
postPatchMkspecs
```
