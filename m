From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pdfminer: replacing pdfminer with pdfminer_six
Date: Tue, 29 May 2018 15:35:24 +0000
Message-ID: <41207.c392822699@nixpkgs.nixlore.dev>
In-Reply-To: <41207@nixpkgs.nixlore.dev>
References: <41207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41207#issuecomment-392822699
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41207&attempt_id=f54332de-cc8f-42d9-a282-7e4f2aa28065)

Attempted: python2.pkgs.pdfminer, python3.pkgs.pdfminer

Partial log (click to expand)
```
tests/test_tools_dumppdf.py ......                                       [ 78%]
tests/test_tools_dumppdf.py ......                                       [ 78%]
tests/test_tools_pdf2txt.py ........                                     [100%]

========================== 38 passed in 22.00 seconds ==========================
tests/test_tools_pdf2txt.py ........                                     [100%]

========================== 38 passed in 23.09 seconds ==========================
/nix/store/mxjhf58wagzavwd8fyvjryrc38rw6v4n-python2.7-pdfminer_six-20170720
/nix/store/aiqhvbj3v0am06p8sqrkzdcphbml343x-python3.6-pdfminer_six-20170720
```
