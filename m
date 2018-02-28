From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remotebox: 2.2 -> 2.4
Date: Wed, 28 Feb 2018 17:30:09 +0000
Message-ID: <35996.c369316502@nixpkgs.nixlore.dev>
In-Reply-To: <35996@nixpkgs.nixlore.dev>
References: <35996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35996#issuecomment-369316502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35996&attempt_id=944e51c7-9f13-40b3-a328-5f6ce7acd8bc)

Partial log (click to expand)
```
'share/remotebox/rbox_lists.pl' -> '/nix/store/js7k3gw45mmqm5abschxszxzy9nz0khj-remotebox-2.4/share/remotebox/rbox_lists.pl'
mkdir: created directory '/nix/store/js7k3gw45mmqm5abschxszxzy9nz0khj-remotebox-2.4/share/applications'
'packagers-readme/remotebox.desktop' -> '/nix/store/js7k3gw45mmqm5abschxszxzy9nz0khj-remotebox-2.4/share/applications/remotebox.desktop'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/js7k3gw45mmqm5abschxszxzy9nz0khj-remotebox-2.4
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/js7k3gw45mmqm5abschxszxzy9nz0khj-remotebox-2.4/bin
patching script interpreter paths in /nix/store/js7k3gw45mmqm5abschxszxzy9nz0khj-remotebox-2.4
/nix/store/js7k3gw45mmqm5abschxszxzy9nz0khj-remotebox-2.4/bin/.remotebox-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/js7k3gw45mmqm5abschxszxzy9nz0khj-remotebox-2.4...
```
