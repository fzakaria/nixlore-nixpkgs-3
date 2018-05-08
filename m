From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init bulletml and rrootage
Date: Tue, 08 May 2018 07:31:23 +0000
Message-ID: <35482.c387311812@nixpkgs.nixlore.dev>
In-Reply-To: <35482@nixpkgs.nixlore.dev>
References: <35482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35482#issuecomment-387311812
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35482&attempt_id=13fbd949-93e4-4987-a5a4-1e4bce0ce667)

Attempted: bulletml, rrootage

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/axdmwlwpx1f6vifjjydw503k72jvnbby-rrootage-0.23a
shrinking /nix/store/axdmwlwpx1f6vifjjydw503k72jvnbby-rrootage-0.23a/bin/rrootage
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/axdmwlwpx1f6vifjjydw503k72jvnbby-rrootage-0.23a/bin
patching script interpreter paths in /nix/store/axdmwlwpx1f6vifjjydw503k72jvnbby-rrootage-0.23a
checking for references to /build in /nix/store/axdmwlwpx1f6vifjjydw503k72jvnbby-rrootage-0.23a...
/nix/store/cvbc3hzjwx0bljbczsnkk6q0n55yqzlj-bulletml-0.0.6
/nix/store/axdmwlwpx1f6vifjjydw503k72jvnbby-rrootage-0.23a
```
