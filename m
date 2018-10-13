From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] notmuch: 0.27 -> 0.28
Date: Sat, 13 Oct 2018 06:22:16 +0000
Message-ID: <48303.c429515288@nixpkgs.nixlore.dev>
In-Reply-To: <48303@nixpkgs.nixlore.dev>
References: <48303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48303#issuecomment-429515288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48303&attempt_id=70a702f2-580a-4231-b100-00270f202462)

Attempted: notmuch

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hhknf3rpn4plyw3hv1aslb98sf3kr3xb-notmuch-0.28
shrinking /nix/store/hhknf3rpn4plyw3hv1aslb98sf3kr3xb-notmuch-0.28/bin/notmuch
shrinking /nix/store/hhknf3rpn4plyw3hv1aslb98sf3kr3xb-notmuch-0.28/lib/libnotmuch.so.5.2.0
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hhknf3rpn4plyw3hv1aslb98sf3kr3xb-notmuch-0.28/lib  /nix/store/hhknf3rpn4plyw3hv1aslb98sf3kr3xb-notmuch-0.28/bin
patching script interpreter paths in /nix/store/hhknf3rpn4plyw3hv1aslb98sf3kr3xb-notmuch-0.28
checking for references to /build in /nix/store/hhknf3rpn4plyw3hv1aslb98sf3kr3xb-notmuch-0.28...
/nix/store/hhknf3rpn4plyw3hv1aslb98sf3kr3xb-notmuch-0.28
```
