From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remotebox: 2.4 -> 2.5
Date: Wed, 02 May 2018 17:22:12 +0000
Message-ID: <39868.c386054762@nixpkgs.nixlore.dev>
In-Reply-To: <39868@nixpkgs.nixlore.dev>
References: <39868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39868#issuecomment-386054762
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39868&attempt_id=bc11506d-e099-413e-879e-228ec0bcf6c9)

Attempted: remotebox

Partial log (click to expand)
```
'share/remotebox/rbox_lists.pl' -> '/nix/store/fka6d0sfandhl4b66542d7i88hyjxpir-remotebox-2.5/share/remotebox/rbox_lists.pl'
mkdir: created directory '/nix/store/fka6d0sfandhl4b66542d7i88hyjxpir-remotebox-2.5/share/applications'
'packagers-readme/remotebox.desktop' -> '/nix/store/fka6d0sfandhl4b66542d7i88hyjxpir-remotebox-2.5/share/applications/remotebox.desktop'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fka6d0sfandhl4b66542d7i88hyjxpir-remotebox-2.5
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fka6d0sfandhl4b66542d7i88hyjxpir-remotebox-2.5/bin
patching script interpreter paths in /nix/store/fka6d0sfandhl4b66542d7i88hyjxpir-remotebox-2.5
/nix/store/fka6d0sfandhl4b66542d7i88hyjxpir-remotebox-2.5/bin/.remotebox-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/13fsgz2l89qflb0ycc5lyxgigpral6g6-perl-5.24.3/bin/perl"
checking for references to /build in /nix/store/fka6d0sfandhl4b66542d7i88hyjxpir-remotebox-2.5...
```
