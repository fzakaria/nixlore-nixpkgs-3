From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pdfminer: replacing pdfminer with pdfminer_six
Date: Tue, 29 May 2018 15:37:59 +0000
Message-ID: <41207.c392823640@nixpkgs.nixlore.dev>
In-Reply-To: <41207@nixpkgs.nixlore.dev>
References: <41207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41207#issuecomment-392823640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41207&attempt_id=4a5e57af-1d25-4ce3-8133-43335abf9d2a)

Attempted: python2.pkgs.pdfminer, python3.pkgs.pdfminer

Partial log (click to expand)
```
tests/test_tools_dumppdf.py ......                                       [ 78%]
tests/test_tools_dumppdf.py ......                                       [ 78%]
tests/test_tools_pdf2txt.py ........                                     [100%]

========================= 38 passed in 174.15 seconds ==========================
tests/test_tools_pdf2txt.py ........                                     [100%]

========================= 38 passed in 181.20 seconds ==========================
/nix/store/1ikx81yi802pwysj960i3ajxdixiiypb-python2.7-pdfminer_six-20170720
/nix/store/4jhynhd3ngx3s6my8s1sr96vgh1kff15-python3.6-pdfminer_six-20170720
```
