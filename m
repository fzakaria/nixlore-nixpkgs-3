From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.locustio: 0.8.1 -> 0.9.0
Date: Fri, 07 Sep 2018 06:37:43 +0000
Message-ID: <46191.c419338433@nixpkgs.nixlore.dev>
In-Reply-To: <46191@nixpkgs.nixlore.dev>
References: <46191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46191#issuecomment-419338433
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46191&attempt_id=bda66eb8-ce76-4baa-818e-ca05ec9e39d2)

Attempted: python36Packages.locustio, python27Packages.locustio

Partial log (click to expand)
```
test_spawn_uneven_locusts (locust.test.test_runners.TestMasterRunner) ... ok
test_spawn_zero_locusts (locust.test.test_runners.TestMasterRunner) ... ok
test_message_serialize (locust.test.test_runners.TestMessageSerializing) ... ok

----------------------------------------------------------------------
Ran 103 tests in 9.160s

OK
/nix/store/q766c3ml3r27573f5gb5nnhb9fycrk1h-python3.6-locustio-0.9.0
/nix/store/993pk8j85vfv1qqq9djnk705k2hf624z-python2.7-locustio-0.9.0
```
