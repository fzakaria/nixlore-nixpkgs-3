From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a function "fetchdir"
Date: Sun, 15 Jun 2014 18:08:46 +0000
Message-ID: <2600.c46122942@nixpkgs.nixlore.dev>
In-Reply-To: <2600@nixpkgs.nixlore.dev>
References: <2600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2600#issuecomment-46122942
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@linquize: But what about @edolstra's comment? If this doesn't work in the general case, I don't think we should merge it. Also, using `src = /path/to/dir` is a pretty good alternative. IMHO, checking the hash of a directory isn't that useful -- I'd rather _not_ have to specify that and when done hacking make a tarball and "lock it down" with a hash.

Close?
