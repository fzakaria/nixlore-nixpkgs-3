From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.Logbook: 1.4.0 -> 1.4.1
Date: Fri, 09 Nov 2018 04:54:45 +0000
Message-ID: <49979.c437250058@nixpkgs.nixlore.dev>
In-Reply-To: <49979@nixpkgs.nixlore.dev>
References: <49979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49979#issuecomment-437250058
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49979&attempt_id=dd165110-019e-4446-babf-1c8fccd9cb7d)

Attempted: python36Packages.Logbook

Partial log (click to expand)
```
tests/test_queues.py ssss...s.sss                                        [ 70%]
tests/test_syslog_handler.py ..                                          [ 71%]
tests/test_test_handler.py ..............................                [ 86%]
tests/test_ticketing.py s                                                [ 87%]
tests/test_unicode.py .......                                            [ 90%]
tests/test_utils.py ...................                                  [100%]

==================== 182 passed, 18 skipped in 2.42 seconds ====================
pytestcachePhase
/nix/store/4i3bj3j1vh0nh544xqnlc2ys46bak7kp-python3.6-Logbook-1.4.1
```
