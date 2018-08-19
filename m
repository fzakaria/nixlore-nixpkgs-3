From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] efl: 1.20.7 -> 1.21.0
Date: Sun, 19 Aug 2018 21:27:18 +0000
Message-ID: <45331.c414157175@nixpkgs.nixlore.dev>
In-Reply-To: <45331@nixpkgs.nixlore.dev>
References: <45331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45331#issuecomment-414157175
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45331&attempt_id=4e9aa1ae-30bc-41b3-9f56-2191b6b08806)

Attempted: enlightenment.efl

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/hwr0pcx2jsnj3lc4li33v579jim19raz-efl-1.21.0/lib  /nix/store/hwr0pcx2jsnj3lc4li33v579jim19raz-efl-1.21.0/bin
patching script interpreter paths in /nix/store/hwr0pcx2jsnj3lc4li33v579jim19raz-efl-1.21.0
/nix/store/hwr0pcx2jsnj3lc4li33v579jim19raz-efl-1.21.0/bin/diffeet: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
/nix/store/hwr0pcx2jsnj3lc4li33v579jim19raz-efl-1.21.0/bin/vieet: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
/nix/store/hwr0pcx2jsnj3lc4li33v579jim19raz-efl-1.21.0/bin/eina-bench-cmp: interpreter directive changed from "/usr/bin/env python2" to "/nix/store/f01rhaxdfip9c49k4mhfjgfrwl5lcamn-python-2.7.15/bin/python2"
/nix/store/hwr0pcx2jsnj3lc4li33v579jim19raz-efl-1.21.0/bin/eo_debug: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
/nix/store/hwr0pcx2jsnj3lc4li33v579jim19raz-efl-1.21.0/bin/edje_recc: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
/nix/store/hwr0pcx2jsnj3lc4li33v579jim19raz-efl-1.21.0/lib/evas/utils/evas_generic_pdf_loader.libreoffice: interpreter directive changed from "/bin/sh" to "/nix/store/79b6s2wql94lwk8dyib2jc4fq8ixl13f-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/hwr0pcx2jsnj3lc4li33v579jim19raz-efl-1.21.0...
/nix/store/hwr0pcx2jsnj3lc4li33v579jim19raz-efl-1.21.0
```
