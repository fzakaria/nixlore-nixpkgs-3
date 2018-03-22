From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick7: 7.0.7-22 -> 7.0.7-27
Date: Thu, 22 Mar 2018 20:31:18 +0000
Message-ID: <37650.c375447398@nixpkgs.nixlore.dev>
In-Reply-To: <37650@nixpkgs.nixlore.dev>
References: <37650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37650#issuecomment-375447398
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37650&attempt_id=a2b988e0-acca-424e-ac57-fc618ef85993)

Attempted: imagemagick7

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/cdac5h7ir729y6x0knkkj1gil9gvqviv-imagemagick-7.0.7-27-dev/lib  /nix/store/cdac5h7ir729y6x0knkkj1gil9gvqviv-imagemagick-7.0.7-27-dev/bin
patching script interpreter paths in /nix/store/cdac5h7ir729y6x0knkkj1gil9gvqviv-imagemagick-7.0.7-27-dev
/nix/store/cdac5h7ir729y6x0knkkj1gil9gvqviv-imagemagick-7.0.7-27-dev/bin/MagickWand-config: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/cdac5h7ir729y6x0knkkj1gil9gvqviv-imagemagick-7.0.7-27-dev/bin/Magick++-config: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
/nix/store/cdac5h7ir729y6x0knkkj1gil9gvqviv-imagemagick-7.0.7-27-dev/bin/MagickCore-config: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/cdac5h7ir729y6x0knkkj1gil9gvqviv-imagemagick-7.0.7-27-dev...
shrinking RPATHs of ELF executables and libraries in /nix/store/g1d6kap35gnnqar5kqp0ackc1n2kkcws-imagemagick-7.0.7-27-doc
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/g1d6kap35gnnqar5kqp0ackc1n2kkcws-imagemagick-7.0.7-27-doc
checking for references to /build in /nix/store/g1d6kap35gnnqar5kqp0ackc1n2kkcws-imagemagick-7.0.7-27-doc...
```
