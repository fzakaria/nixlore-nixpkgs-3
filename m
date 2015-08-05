From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pysolfc
Date: Wed, 05 Aug 2015 13:08:06 +0000
Message-ID: <9109.c127992173@nixpkgs.nixlore.dev>
In-Reply-To: <9109@nixpkgs.nixlore.dev>
References: <9109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9109#issuecomment-127992173
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres On your local clone you can do something like this:

``` sh
$ git checkout pysolfc        # switch to your branch
$ git fetch origin            # fetch current nixpkgs master (if remote is called origin)
$ git rebase origin/master    # rebase against current master
# you will get a list of files with conflicts, fix these & add the files with `git add`
$ git rebase --continue
$ git push -f AndersonTorres  # if the remote of your github clone is called AndersonTorres
```
