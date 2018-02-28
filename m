From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remotebox: 2.2 -> 2.4
Date: Wed, 28 Feb 2018 03:52:20 +0000
Message-ID: <35996.c369113011@nixpkgs.nixlore.dev>
In-Reply-To: <35996@nixpkgs.nixlore.dev>
References: <35996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35996#issuecomment-369113011
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35996&attempt_id=5ab7f6d4-820e-466f-8c8e-c857363bd6cb)

Partial log (click to expand)
```
'share/remotebox/rbox_lists.pl' -> '/nix/store/5p43l2r5y6m0sdpyxwcwiv381ycglami-remotebox-2.4/share/remotebox/rbox_lists.pl'
mkdir: created directory '/nix/store/5p43l2r5y6m0sdpyxwcwiv381ycglami-remotebox-2.4/share/applications'
'packagers-readme/remotebox.desktop' -> '/nix/store/5p43l2r5y6m0sdpyxwcwiv381ycglami-remotebox-2.4/share/applications/remotebox.desktop'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5p43l2r5y6m0sdpyxwcwiv381ycglami-remotebox-2.4
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/5p43l2r5y6m0sdpyxwcwiv381ycglami-remotebox-2.4/bin 
patching script interpreter paths in /nix/store/5p43l2r5y6m0sdpyxwcwiv381ycglami-remotebox-2.4
/nix/store/5p43l2r5y6m0sdpyxwcwiv381ycglami-remotebox-2.4/bin/.remotebox-wrapped: interpreter directive changed from "/usr/bin/env perl" to "/nix/store/s029gmjpgvm776wfb56naqny9qja9339-perl-5.24.3/bin/perl"
checking for references to /tmp/nix-build-remotebox-2.4.drv-0 in /nix/store/5p43l2r5y6m0sdpyxwcwiv381ycglami-remotebox-2.4...
```
