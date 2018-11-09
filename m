From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.Logbook: 1.4.0 -> 1.4.1
Date: Fri, 09 Nov 2018 04:54:36 +0000
Message-ID: <49979.c437250045@nixpkgs.nixlore.dev>
In-Reply-To: <49979@nixpkgs.nixlore.dev>
References: <49979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49979#issuecomment-437250045
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49979&attempt_id=0550e49f-76d1-4119-b1b9-6bce45b3a74a)

Attempted: python36Packages.Logbook

Partial log (click to expand)
```
tests/test_queues.py ssss...s.sss                                        [ 70%]
tests/test_syslog_handler.py ..                                          [ 71%]
tests/test_test_handler.py ..............................                [ 86%]
tests/test_ticketing.py s                                                [ 87%]
tests/test_unicode.py .......                                            [ 90%]
tests/test_utils.py ...................                                  [100%]

==================== 182 passed, 18 skipped in 2.10 seconds ====================
pytestcachePhase
/nix/store/0icdsl08w5hby9z1d1hgs94lb7pkv3cn-python3.6-Logbook-1.4.1
```
