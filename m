From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdfpc: 4.1 -> 4.1.1
Date: Mon, 07 May 2018 06:39:12 +0000
Message-ID: <40074.c386971879@nixpkgs.nixlore.dev>
In-Reply-To: <40074@nixpkgs.nixlore.dev>
References: <40074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40074#issuecomment-386971879
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40074&attempt_id=cf1c6016-086d-49a6-b6df-073532e3e526)

Attempted: pdfpc

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/78kwvfc3lqhrm6sb80dnbjkbvwlm05vl-pdfpc-4.1.1
shrinking /nix/store/78kwvfc3lqhrm6sb80dnbjkbvwlm05vl-pdfpc-4.1.1/bin/.pdfpc-wrapped
gzipping man pages under /nix/store/78kwvfc3lqhrm6sb80dnbjkbvwlm05vl-pdfpc-4.1.1/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/78kwvfc3lqhrm6sb80dnbjkbvwlm05vl-pdfpc-4.1.1/bin
patching script interpreter paths in /nix/store/78kwvfc3lqhrm6sb80dnbjkbvwlm05vl-pdfpc-4.1.1
checking for references to /build in /nix/store/78kwvfc3lqhrm6sb80dnbjkbvwlm05vl-pdfpc-4.1.1...
/nix/store/78kwvfc3lqhrm6sb80dnbjkbvwlm05vl-pdfpc-4.1.1
```
