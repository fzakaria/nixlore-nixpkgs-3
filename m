From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 06 Apr 2018 13:31:50 +0000
Message-ID: <38483.c379254102@nixpkgs.nixlore.dev>
In-Reply-To: <38483@nixpkgs.nixlore.dev>
References: <38483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38483#issuecomment-379254102
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38483&attempt_id=c33f7f27-837e-40c9-b50b-eaefc78c3d41)

Attempted: beancount, home-assistant, mitmproxy, python

The following builds were skipped because they don't evaluate on x86_64-darwin: bonfire, buku

Partial log (click to expand)
```
test/pathod/language/test_http2.py ........................[36m                    [0m
test/pathod/language/test_websockets.py ..........[36m                             [0m
test/pathod/language/test_writer.py ......[36m                                     [0m
test/pathod/protocols/test_http2.py ...........................

[32m[1m================= 1337 passed, 15 deselected in 64.47 seconds ==================[0m
/nix/store/927lil17z0h12lvbziw4dsrin3rllxna-python3.6-beancount-2.0.0
/nix/store/gnh4386ljgxgqm1ygcfk5dwrgdb0b0b4-homeassistant-0.65.5
/nix/store/6n9zlh1rdhsmmh4jv5zvpnl5qir8d451-python3.6-mitmproxy-3.0.4
/nix/store/1x069g63p15s0mi8av2d0zqpj6hgdssx-python-2.7.14
```
