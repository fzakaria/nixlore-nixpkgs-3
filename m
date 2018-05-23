From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pynmea2: init at 1.12.0
Date: Wed, 23 May 2018 23:08:11 +0000
Message-ID: <40757.c391528490@nixpkgs.nixlore.dev>
In-Reply-To: <40757@nixpkgs.nixlore.dev>
References: <40757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40757#issuecomment-391528490
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40757&attempt_id=58ad7c39-deef-4169-abeb-567d66e00af0)

Attempted: python2.pkgs.pynmea2, python3.pkgs.pynmea2

Partial log (click to expand)
```
test/test_proprietary.py ..............                                  [ 30%]
test/test_pynmea.py ..................                                   [ 60%]
test/test_rdi.py .                                                       [ 61%]
test/test_stream.py .....                                                [ 70%]
test/test_sxn.py ..                                                      [ 73%]
test/test_types.py ................                                      [100%]

========================== 60 passed in 5.57 seconds ===========================
/nix/store/01kqi2iyhp90i5widr48xwlfi99qblmn-python2.7-pynmea2-1.12.0
/nix/store/r770gx5nriap4lxyskp1wn5l40drhhwq-python3.6-pynmea2-1.12.0
```
