From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.ansiconv: init at 1.0.0
Date: Sat, 09 Jun 2018 03:03:59 +0000
Message-ID: <41681.c395934821@nixpkgs.nixlore.dev>
In-Reply-To: <41681@nixpkgs.nixlore.dev>
References: <41681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41681#issuecomment-395934821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41681&attempt_id=f7789891-8069-4141-809d-39f1c7124bde)

Attempted: python2.pkgs.ansiconv, python3.pkgs.ansiconv

Partial log (click to expand)
```
============================= test session starts ==============================
platform darwin -- Python 3.6.5, pytest-3.5.1, py-1.5.3, pluggy-0.6.0
rootdir: /private/tmp/nix-build-python3.6-ansiconv-1.0.0.drv-0/source, inifile:
collected 11 items

test/test_ansiconv.py ...........                                        [100%]

========================== 11 passed in 0.03 seconds ===========================
/nix/store/xhyfpfdjrshlv7xk7fbdccrixqykmcff-python2.7-ansiconv-1.0.0
/nix/store/5asi1fgmc2ijzz544myih7qjxgs3fhqs-python3.6-ansiconv-1.0.0
```
