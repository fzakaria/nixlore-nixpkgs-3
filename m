From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.distributed: 1.15.1 -> 1.22.1
Date: Wed, 08 Aug 2018 20:24:06 +0000
Message-ID: <44657.c411540022@nixpkgs.nixlore.dev>
In-Reply-To: <44657@nixpkgs.nixlore.dev>
References: <44657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44657#issuecomment-411540022
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44657&attempt_id=2490fdc0-8439-44f9-95c9-9055e826f161)

Attempted: python2.pkgs.pytest-timeout, python3.pkgs.pytest-timeout, python2.pkgs.pytest-faulthandler, python3.pkgs.pytest-faulthandler

Partial log (click to expand)
```
test_pytest_timeout.py ...................................               [100%]

========================== 35 passed in 52.28 seconds ==========================
test_pytest_timeout.py ...................................               [100%]

========================== 35 passed in 54.43 seconds ==========================
/nix/store/rplfrxvynrzr52fvlh84n2alflm0n9i8-python2.7-pytest-timeout-1.3.1
/nix/store/10fm64nzifdpbx05ch13h4wl3s24wjg4-python3.6-pytest-timeout-1.3.1
/nix/store/rymlxx9b5d3lsdvqb6lkdn8pdzaiv6kp-python2.7-pytest-faulthandler-1.5.0
/nix/store/cy1a9fzh5nvlf8bmsy0fbkyg1szl67zd-python3.6-pytest-faulthandler-1.5.0
```
