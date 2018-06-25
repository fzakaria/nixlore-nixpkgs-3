From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lollypop: 0.9.514 -> 0.9.516
Date: Mon, 25 Jun 2018 09:23:08 +0000
Message-ID: <42451.c399888344@nixpkgs.nixlore.dev>
In-Reply-To: <42451@nixpkgs.nixlore.dev>
References: <42451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42451#issuecomment-399888344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42451&attempt_id=72066743-11c6-4e59-9bce-ae9adca92eab)

Attempted: lollypop

Partial log (click to expand)
```
Wrapping program /nix/store/p9aj93ccln8j1idn6axxmn2kjkgig23b-lollypop-0.9.516/bin/lollypop
Wrapping program /nix/store/p9aj93ccln8j1idn6axxmn2kjkgig23b-lollypop-0.9.516/libexec/lollypop-sp
shrinking RPATHs of ELF executables and libraries in /nix/store/p9aj93ccln8j1idn6axxmn2kjkgig23b-lollypop-0.9.516
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/p9aj93ccln8j1idn6axxmn2kjkgig23b-lollypop-0.9.516/lib  /nix/store/p9aj93ccln8j1idn6axxmn2kjkgig23b-lollypop-0.9.516/libexec  /nix/store/p9aj93ccln8j1idn6axxmn2kjkgig23b-lollypop-0.9.516/bin
patching script interpreter paths in /nix/store/p9aj93ccln8j1idn6axxmn2kjkgig23b-lollypop-0.9.516
checking for references to /build in /nix/store/p9aj93ccln8j1idn6axxmn2kjkgig23b-lollypop-0.9.516...
wrapping `/nix/store/p9aj93ccln8j1idn6axxmn2kjkgig23b-lollypop-0.9.516/bin/.lollypop-wrapped'...
wrapping `/nix/store/p9aj93ccln8j1idn6axxmn2kjkgig23b-lollypop-0.9.516/bin/.lollypop-cli-wrapped'...
/nix/store/p9aj93ccln8j1idn6axxmn2kjkgig23b-lollypop-0.9.516
```
