From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sc-controller: 0.4.4 -> 0.4.5
Date: Thu, 01 Nov 2018 08:31:17 +0000
Message-ID: <49543.c434969987@nixpkgs.nixlore.dev>
In-Reply-To: <49543@nixpkgs.nixlore.dev>
References: <49543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49543#issuecomment-434969987
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49543&attempt_id=e7e1174c-46f6-4433-8a33-34c68a4f3e4e)

Attempted: sc-controller

Partial log (click to expand)
```
tests/test_parser/test_special_actions.py .............                  [ 61%]
tests/test_profile/test_actions.py ......................                [ 77%]
tests/test_profile/test_modeshift.py ..                                  [ 78%]
tests/test_profile/test_modifiers.py ..................                  [ 91%]
tests/test_profile/test_special_actions.py ...........                   [ 99%]
tests/test_strings/test_modifiers.py .                                   [100%]

========================== 140 passed in 2.60 seconds ==========================
pytestcachePhase
/nix/store/686cisarjxlrxfl3fl6fsfnlha8sj327-sc-controller-0.4.5
```
