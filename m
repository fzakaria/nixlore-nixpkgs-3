From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.praw: 5.4.0 -> 6.0.0
Date: Fri, 26 Oct 2018 17:05:39 +0000
Message-ID: <49166.c433477352@nixpkgs.nixlore.dev>
In-Reply-To: <49166@nixpkgs.nixlore.dev>
References: <49166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49166#issuecomment-433477352
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49166&attempt_id=3d9b2e42-31c7-4c39-81d0-6b636ce7df80)

Attempted: python36Packages.praw

Partial log (click to expand)
```
tests/unit/models/reddit/test_modmail.py ..                              [ 93%]
tests/unit/models/reddit/test_more.py ..                                 [ 93%]
tests/unit/models/reddit/test_redditor.py ..........                     [ 95%]
tests/unit/models/reddit/test_submission.py ...........                  [ 97%]
tests/unit/models/reddit/test_subreddit.py ..........                    [ 99%]
tests/unit/models/reddit/test_wikipage.py .....                          [100%]

========================= 596 passed in 20.27 seconds ==========================
pytestcachePhase
/nix/store/yqww1hdk5prn7f5jx6ra6hddw75w9xg4-python3.6-praw-6.0.0
```
