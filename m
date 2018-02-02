From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.aiohttp: 2.3.9 -> 2.3.10
Date: Fri, 02 Feb 2018 15:16:58 +0000
Message-ID: <34528.c362614283@nixpkgs.nixlore.dev>
In-Reply-To: <34528@nixpkgs.nixlore.dev>
References: <34528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34528#issuecomment-362614283
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34528&attempt_id=none)

Partial log (click to expand)
```
tests/test_py35/test_client.py ........                                  [ 98%]
tests/test_py35/test_client_websocket_35.py .....                        [ 98%]
tests/test_py35/test_multipart_35.py ..                                  [ 98%]
tests/test_py35/test_resp.py .......                                     [ 99%]
tests/test_py35/test_streams_35.py .........                             [ 99%]
tests/test_py35/test_test_utils_35.py .........                          [ 99%]
tests/test_py35/test_web_websocket_35.py ..                              [100%]

============= 2008 passed, 25 skipped, 5 xfailed in 187.89 seconds =============
/nix/store/7hc4drnb0r90k78164bnw8r902q7xay7-python3.6-aiohttp-2.3.10
```
