From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nbstripout: fix tests
Date: Sun, 08 Apr 2018 13:12:14 +0000
Message-ID: <38370.c379549554@nixpkgs.nixlore.dev>
In-Reply-To: <38370@nixpkgs.nixlore.dev>
References: <38370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38370#issuecomment-379549554
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38370&attempt_id=043cd8a0-f04f-411b-b031-dc54e07f7e9a)

Attempted: nbstripout

Partial log (click to expand)
```
tests/test-hg.t .                                                        [ 45%]
tests/test-keep-count.t .                                                [ 54%]
tests/test-keep-output-keep-count.t .                                    [ 63%]
tests/test-keep-output.t .                                               [ 72%]
tests/test-metadata.t .                                                  [ 81%]
tests/test-unicode.t .                                                   [ 90%]
tests/test-widgets.t .                                                   [100%]

========================== 11 passed in 11.56 seconds ==========================
/nix/store/kbasnza4zjns6b6bffaykpk51g90q9a6-nbstripout-0.3.1
```
