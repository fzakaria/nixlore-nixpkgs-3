From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastpbkdf2: init at 0.2
Date: Sat, 13 Oct 2018 08:14:47 +0000
Message-ID: <47988.c429521486@nixpkgs.nixlore.dev>
In-Reply-To: <47988@nixpkgs.nixlore.dev>
References: <47988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47988#issuecomment-429521486
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47988&attempt_id=37959283-6bdd-42ff-b845-1e9fc8ea186a)

Attempted: python3Packages.fastpbkdf2

Partial log (click to expand)
```
============================= test session starts ==============================
platform linux -- Python 3.6.6, pytest-3.7.4, py-1.5.4, pluggy-0.7.1
rootdir: /build/source, inifile:
collected 7 items

tests/test_fastpbkdf2.py .......                                         [100%]

=========================== 7 passed in 3.53 seconds ===========================
pytestcachePhase
/nix/store/a2lima411nyznh7hwhgx8v39vpjpsc4j-python3.6-fastpbkdf2-0.2
```
