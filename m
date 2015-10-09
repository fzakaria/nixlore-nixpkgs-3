From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ipython: add darwin-specific dependencies
Date: Fri, 09 Oct 2015 12:22:28 +0000
Message-ID: <10250.c146849344@nixpkgs.nixlore.dev>
In-Reply-To: <10250@nixpkgs.nixlore.dev>
References: <10250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10250#issuecomment-146849344
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, anyone know why the travis build is failing? It's consistently getting:

```
=== Checking PR

Traceback (most recent call last):
    [ ... ]
  File "/home/travis/build/NixOS/nixpkgs/nox/nox/review.py", line 96, in review_pr
    click.style(payload['title'], bold=True)))
KeyError: 'title'

The command "./maintainers/scripts/travis-nox-review-pr.sh build" exited with 1.
```
