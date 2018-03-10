From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asyncio: move to own directory
Date: Sat, 10 Mar 2018 18:20:31 +0000
Message-ID: <36751.c372052069@nixpkgs.nixlore.dev>
In-Reply-To: <36751@nixpkgs.nixlore.dev>
References: <36751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36751#issuecomment-372052069
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36751&attempt_id=43043833-7e5a-41d0-bf4d-c3582dbbc562)

Partial log (click to expand)
```
test/test_logger.py ....                                                 [ 39%]
test/test_manager.py ..............                                      [ 51%]
test/test_messaging.py ........                                          [ 58%]
test/test_stream.py ................................                     [ 85%]
test/test_utils.py .                                                     [ 86%]
test/test_websocket.py ................                                  [100%]

============================== 3 tests deselected ==============================
=================== 118 passed, 3 deselected in 4.11 seconds ===================
/nix/store/8nrk6q345xsys7x4jwaz9y1c1r5kiz4a-python3.6-ws4py-0.4.3
```
