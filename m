From: "pandaman64" <pandaman64@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qiskit: init at 0.4.15
Date: Mon, 28 May 2018 12:03:56 +0000
Message-ID: <40395.c392509008@nixpkgs.nixlore.dev>
In-Reply-To: <40395@nixpkgs.nixlore.dev>
References: <40395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40395#issuecomment-392509008
X-GitHub-Login: pandaman64
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`cairocffi` is broken?
```
../../nix/store/i47jxql6wcgd8vkxqh0hc9420d6zddq6-python3.6-cairocffi-0.8.0/lib/python3.6/site-packages/cairocffi/test_cairo.py . [  2%]
........./nix/store/7b2p80jk29w7jz2d907nsbpqgxr1zk98-stdenv-linux/setup: line 1283:  2901 Aborted                 py.test $out/lib/python3.6/site-packages
builder for '/nix/store/gg7cy17sad8lmnvyaxbqs5h00lisd0qa-python3.6-cairocffi-0.8.0.drv' failed with exit code 134
```
