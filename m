From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Easy to check to be unquestionably good changes
Date: Wed, 25 Mar 2015 18:44:59 +0000
Message-ID: <6968.c86167593@nixpkgs.nixlore.dev>
In-Reply-To: <6968@nixpkgs.nixlore.dev>
References: <6968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6968#issuecomment-86167593
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti okay, that is a valid point. But as a submitter I'd say that with that many changes it is far more work to split them into separate branches and test them (because then I would have to split my tests into branches), and if I still want to use these changes myself (I do) I would need either merge all these split branches together generating a huge bloated history and then rebase the next set of dependent patches on top and repeat (the only idea of this gives me chills), or maintain all these branches separately from my own master, which would probably be more manageable (except it would need far more `git` calls to do the same stuff than with a single branch and interactive rebase), but would clutter my `git log` to the point of unreadability.
