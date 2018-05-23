From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pynmea2: init at 1.12.0
Date: Wed, 23 May 2018 23:07:29 +0000
Message-ID: <40757.c391528382@nixpkgs.nixlore.dev>
In-Reply-To: <40757@nixpkgs.nixlore.dev>
References: <40757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40757#issuecomment-391528382
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40757&attempt_id=f24f3981-73fd-48f6-ad22-be22f1d57260)

Attempted: python2.pkgs.pynmea2, python3.pkgs.pynmea2

Partial log (click to expand)
```
test/test_proprietary.py ..............                                  [ 30%]
test/test_pynmea.py ..................                                   [ 60%]
test/test_rdi.py .                                                       [ 61%]
test/test_stream.py .....                                                [ 70%]
test/test_sxn.py ..                                                      [ 73%]
test/test_types.py ................                                      [100%]

========================== 60 passed in 0.35 seconds ===========================
/nix/store/j69j2sngfkn7rizcp8l2wq3ni80cpp0z-python2.7-pynmea2-1.12.0
/nix/store/k67dm5c6wznp5g0avvmy5yd63q9dzar4-python3.6-pynmea2-1.12.0
```
