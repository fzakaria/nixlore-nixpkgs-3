From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.supervise_api: 0.4.0 -> 0.5.3
Date: Fri, 04 May 2018 19:27:19 +0000
Message-ID: <39931.c386708635@nixpkgs.nixlore.dev>
In-Reply-To: <39931@nixpkgs.nixlore.dev>
References: <39931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39931#issuecomment-386708635
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39931&attempt_id=ed91641e-e657-4c19-bcbb-890fa9fc5869)

Attempted: python2.pkgs.supervise_api, python3.pkgs.supervise_api

Partial log (click to expand)
```
test_relpath (supervise_api.tests.test_supervise.TestSupervise) ... ok
test_setsid (supervise_api.tests.test_supervise.TestSupervise) ... ok
test_setsid_and_nohup (supervise_api.tests.test_supervise.TestSupervise) ... ok

----------------------------------------------------------------------
Ran 18 tests in 0.728s

OK
/nix/store/62rq40njfglci18yxm9gxpwd0ba2m91j-python2.7-supervise_api-0.5.3
/nix/store/zrldm90xiaql57kddpk9aap63q4xaq2s-python3.6-supervise_api-0.5.3
```
