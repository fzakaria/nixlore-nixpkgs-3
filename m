From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastpbkdf2: init at 0.2
Date: Sat, 13 Oct 2018 08:14:12 +0000
Message-ID: <47988.c429521447@nixpkgs.nixlore.dev>
In-Reply-To: <47988@nixpkgs.nixlore.dev>
References: <47988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47988#issuecomment-429521447
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47988&attempt_id=71d80a99-247b-4c52-9d85-6c0a8f3a64c6)

Attempted: python3Packages.fastpbkdf2

Partial log (click to expand)
```
============================= test session starts ==============================
platform linux -- Python 3.6.6, pytest-3.7.4, py-1.5.4, pluggy-0.7.1
rootdir: /build/source, inifile:
collected 7 items

tests/test_fastpbkdf2.py .......                                         [100%]

=========================== 7 passed in 2.01 seconds ===========================
pytestcachePhase
/nix/store/xcq062vq7dj646cki4rh5cp3bb07c0jn-python3.6-fastpbkdf2-0.2
```
