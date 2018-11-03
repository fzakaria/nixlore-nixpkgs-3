From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.fastpbkdf2: init at 0.2
Date: Sat, 03 Nov 2018 14:39:31 +0000
Message-ID: <47988.c435592896@nixpkgs.nixlore.dev>
In-Reply-To: <47988@nixpkgs.nixlore.dev>
References: <47988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47988#issuecomment-435592896
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47988&attempt_id=812337cd-c9b3-47a7-a75c-6173e9ba5b5b)

Attempted: python2.pkgs.fastpbkdf2, python3.pkgs.fastpbkdf2

Partial log (click to expand)
```
tests/test_fastpbkdf2.py .......                                         [100%]

=========================== 7 passed in 2.78 seconds ===========================
pytestcachePhase
tests/test_fastpbkdf2.py .......                                         [100%]

=========================== 7 passed in 2.75 seconds ===========================
pytestcachePhase
/nix/store/1xj3q22jq6rh5jdfmz73c50agn4hhg53-python2.7-fastpbkdf2-0.2
/nix/store/904x72szl9f83pli8qpa08b5zcgw2z7f-python3.6-fastpbkdf2-0.2
```
