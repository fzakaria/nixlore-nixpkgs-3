From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pdfx: init at 1.3.1
Date: Fri, 13 Jul 2018 12:30:09 +0000
Message-ID: <42815.c404819157@nixpkgs.nixlore.dev>
In-Reply-To: <42815@nixpkgs.nixlore.dev>
References: <42815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42815#issuecomment-404819157
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42815&attempt_id=f9fa0677-e3a0-42b7-9fe0-99ad1a759495)

Attempted: python2.pkgs.pdfx, python3.pkgs.pdfx

Partial log (click to expand)
```

tests/test_cli.py .                                                      [ 33%]
tests/test_pdfx.py ..                                                    [100%]

========================== 3 passed in 25.42 seconds ===========================
tests/test_pdfx.py ..                                                    [100%]

========================== 3 passed in 28.00 seconds ===========================
/nix/store/7pkwbj705xvhhmf59jn0k8m0kzxi5hwh-python2.7-pdfx-1.3.1
/nix/store/jvjq98mh0znq3l6whzgih05ambzzvrbp-python3.6-pdfx-1.3.1
```
