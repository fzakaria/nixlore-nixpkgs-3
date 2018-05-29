From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pdfminer: replacing pdfminer with pdfminer_six
Date: Tue, 29 May 2018 15:51:57 +0000
Message-ID: <41207.c392829108@nixpkgs.nixlore.dev>
In-Reply-To: <41207@nixpkgs.nixlore.dev>
References: <41207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41207#issuecomment-392829108
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41207&attempt_id=84508333-979c-41de-b18c-22276a72dcdc)

Attempted: python2.pkgs.pdfminer, python3.pkgs.pdfminer

Partial log (click to expand)
```

tests/test_pdfminer_ccitt.py ................                            [ 42%]
tests/test_pdfminer_crypto.py ......                                     [ 57%]
tests/test_pdfminer_psparser.py ..                                       [ 63%]
tests/test_tools_dumppdf.py ......                                       [ 78%]
tests/test_tools_pdf2txt.py ........                                     [100%]

========================== 38 passed in 24.38 seconds ==========================
/nix/store/dyh0bi12l3jzjncd1yqp52qxsv6czggw-python2.7-pdfminer_six-20170720
/nix/store/bzcj183f22vqmw4yyv55sq6dz9f6nvlq-python3.6-pdfminer_six-20170720
```
