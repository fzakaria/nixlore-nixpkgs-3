From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] home-assistant: add a few knobs and make config YAML
Date: Tue, 24 Apr 2018 19:04:54 +0000
Message-ID: <39304.c384044923@nixpkgs.nixlore.dev>
In-Reply-To: <39304@nixpkgs.nixlore.dev>
References: <39304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39304#issuecomment-384044923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39304&attempt_id=3a47b12e-6b23-47c6-aa06-baa2e64ab16c)

Attempted: home-assistant, remarshal

Partial log (click to expand)
```
test_yaml_style_gt (tests.test_remarshal.TestRemarshal) ... ok
test_yaml_style_pipe (tests.test_remarshal.TestRemarshal) ... ok
test_yaml_style_single_quote (tests.test_remarshal.TestRemarshal) ... ok

----------------------------------------------------------------------
Ran 21 tests in 0.235s

OK
/nix/store/1pz9ah4b6z5fi9hka0jmhcvnfy989acw-homeassistant-0.67.1
/nix/store/4crzbag3q9q32q5gdlmywb76rq6y8mva-remarshal-0.7.0
```
