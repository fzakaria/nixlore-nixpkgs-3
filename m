From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cutelyst: 2.4.1 -> 2.5.1
Date: Thu, 09 Aug 2018 01:46:29 +0000
Message-ID: <44790.c411610575@nixpkgs.nixlore.dev>
In-Reply-To: <44790@nixpkgs.nixlore.dev>
References: <44790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44790#issuecomment-411610575
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44790&attempt_id=af0a7031-920f-40c8-819b-a839d8edc061)

Attempted: cutelyst

Partial log (click to expand)
```
shrinking /nix/store/nip7m0xadl76k2rhgqrgdaria3i6pwqa-cutelyst-2.5.1/lib/libCutelyst2Qt5UtilsValidator.so.2.5.1
shrinking /nix/store/nip7m0xadl76k2rhgqrgdaria3i6pwqa-cutelyst-2.5.1/lib/libCutelyst2Qt5Wsgi.so.2.5.1
shrinking /nix/store/nip7m0xadl76k2rhgqrgdaria3i6pwqa-cutelyst-2.5.1/bin/.cutelyst-wsgi2-wrapped
shrinking /nix/store/nip7m0xadl76k2rhgqrgdaria3i6pwqa-cutelyst-2.5.1/bin/.cutelyst2-wrapped
gzipping man pages under /nix/store/nip7m0xadl76k2rhgqrgdaria3i6pwqa-cutelyst-2.5.1/share/man/
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nip7m0xadl76k2rhgqrgdaria3i6pwqa-cutelyst-2.5.1/lib  /nix/store/nip7m0xadl76k2rhgqrgdaria3i6pwqa-cutelyst-2.5.1/bin
patching script interpreter paths in /nix/store/nip7m0xadl76k2rhgqrgdaria3i6pwqa-cutelyst-2.5.1
checking for references to /build in /nix/store/nip7m0xadl76k2rhgqrgdaria3i6pwqa-cutelyst-2.5.1...
postPatchMkspecs
```
