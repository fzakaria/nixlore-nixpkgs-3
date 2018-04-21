From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add a few knobs and make config YAML
Date: Sat, 21 Apr 2018 14:57:45 +0000
Message-ID: <39304.c383303169@nixpkgs.nixlore.dev>
In-Reply-To: <39304@nixpkgs.nixlore.dev>
References: <39304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39304#issuecomment-383303169
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39304&attempt_id=ae1d8953-2d27-4221-8b31-7faeacf92a79)

Attempted: home-assistant, remarshal

Partial log (click to expand)
```
test_yaml_style_gt (tests.test_remarshal.TestRemarshal) ... ok
test_yaml_style_pipe (tests.test_remarshal.TestRemarshal) ... ok
test_yaml_style_single_quote (tests.test_remarshal.TestRemarshal) ... ok

----------------------------------------------------------------------
Ran 21 tests in 0.034s

OK
/nix/store/zq14zsfjvhfy651qr043dz25zahxci53-homeassistant-0.67.1
/nix/store/1pw16l84gycjbssvk20xxxw2mvdjp90q-remarshal-0.7.0
```
