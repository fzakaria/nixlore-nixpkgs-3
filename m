From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pdfx: init at 1.3.1
Date: Fri, 13 Jul 2018 12:30:06 +0000
Message-ID: <42815.c404819148@nixpkgs.nixlore.dev>
In-Reply-To: <42815@nixpkgs.nixlore.dev>
References: <42815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42815#issuecomment-404819148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42815&attempt_id=353d4d13-6a8e-40ca-adfe-5a7f9c0b2905)

Attempted: python2.pkgs.pdfx, python3.pkgs.pdfx

Partial log (click to expand)
```
platform linux2 -- Python 2.7.15, pytest-3.6.2, py-1.5.3, pluggy-0.6.0
rootdir: /build/source, inifile:
collected 3 items

tests/test_cli.py .                                                      [ 33%]
tests/test_pdfx.py ..                                                    [100%]

=========================== 3 passed in 6.05 seconds ===========================
/nix/store/3k8cjmw12sqs508ckm5g5idimqv3f01q-python2.7-pdfx-1.3.1
/nix/store/f6qw8q4a2chxy5mzkzpdcw2q8lpalryq-python3.6-pdfx-1.3.1
```
