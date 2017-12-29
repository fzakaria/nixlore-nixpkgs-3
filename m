From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bitscope: init at 2017-12-28
Date: Fri, 29 Dec 2017 10:16:59 +0000
Message-ID: <33148.c354426897@nixpkgs.nixlore.dev>
In-Reply-To: <33148@nixpkgs.nixlore.dev>
References: <33148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33148#issuecomment-354426897
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you misunderstood what I meant about the maintainers commit. I meant to have one commit, the first, that _only adds you to lib/maintainers.nix_, followed by a commit that adds the bitscope package (with you as maintainer). Currently the separation I was looking for is not there -- both commits touch the bitscope package.

Also, the new commit message for adding bitscope could use some cleanup:

```
    bitscope: init at 2017-12-28

    bitscope: init at 2017-12-28

    bitscope: init at 2017-12-28

    One of my professors used to say "Meten is weten" so here goes...

    bitscope: refactored, re-ordered set members

    bitscope: refactored, shared helper to common.nix

    bitscope: fix underscores in name to dash

    bitscope: refactor, defining name in common
```

Let me know if you'd like me to rebase / amend / edit commit messages before applying to master.
