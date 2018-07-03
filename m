From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xonsh: 0.6.7 -> 0.6.8
Date: Tue, 03 Jul 2018 19:53:20 +0000
Message-ID: <42930.c402273981@nixpkgs.nixlore.dev>
In-Reply-To: <42930@nixpkgs.nixlore.dev>
References: <42930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42930#issuecomment-402273981
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42930&attempt_id=47edf0e2-93bd-46e7-9bb6-0a97ba38f53f)

Attempted: xonsh

Partial log (click to expand)
```
tests/test_xoreutils.py ......                                           [ 99%]
tests/aliases/test_source.py ..                                          [100%]

=============================== warnings summary ===============================
<undetermined location>
  [pytest] section in setup.cfg files is deprecated, use [tool:pytest] instead.

-- Docs: http://doc.pytest.org/en/latest/warnings.html
====== 2999 passed, 23 skipped, 4 deselected, 1 warnings in 39.23 seconds ======
/nix/store/amq3z9wrhlzziyly11ppcgh35k93iggj-xonsh-0.6.8
```
