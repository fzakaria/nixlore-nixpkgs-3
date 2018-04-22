From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add a few knobs and make config YAML
Date: Sun, 22 Apr 2018 03:03:06 +0000
Message-ID: <39304.c383351609@nixpkgs.nixlore.dev>
In-Reply-To: <39304@nixpkgs.nixlore.dev>
References: <39304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39304#issuecomment-383351609
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39304&attempt_id=2a6bd144-87c2-4d55-846a-57236f248827)

Attempted: home-assistant, remarshal

Partial log (click to expand)
```
test_yaml_style_gt (tests.test_remarshal.TestRemarshal) ... ok
test_yaml_style_pipe (tests.test_remarshal.TestRemarshal) ... ok
test_yaml_style_single_quote (tests.test_remarshal.TestRemarshal) ... ok

----------------------------------------------------------------------
Ran 21 tests in 0.039s

OK
/nix/store/zq14zsfjvhfy651qr043dz25zahxci53-homeassistant-0.67.1
/nix/store/csqcqnnl00mx2pq7aw441ddvwfra1pry-remarshal-0.7.0
```
