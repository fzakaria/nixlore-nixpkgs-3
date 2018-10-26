From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python36Packages.praw: 5.4.0 -> 6.0.0
Date: Fri, 26 Oct 2018 17:05:40 +0000
Message-ID: <49166.c433477356@nixpkgs.nixlore.dev>
In-Reply-To: <49166@nixpkgs.nixlore.dev>
References: <49166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49166#issuecomment-433477356
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49166&attempt_id=876daafa-3879-4b8d-95cf-435b588f5c85)

Attempted: python36Packages.praw

Partial log (click to expand)
```
tests/unit/models/reddit/test_modmail.py ..                              [ 93%]
tests/unit/models/reddit/test_more.py ..                                 [ 93%]
tests/unit/models/reddit/test_redditor.py ..........                     [ 95%]
tests/unit/models/reddit/test_submission.py ...........                  [ 97%]
tests/unit/models/reddit/test_subreddit.py ..........                    [ 99%]
tests/unit/models/reddit/test_wikipage.py .....                          [100%]

========================= 596 passed in 22.53 seconds ==========================
pytestcachePhase
/nix/store/l21xcs2a0pn5rd0fsipaff256l7h69s1-python3.6-praw-6.0.0
```
