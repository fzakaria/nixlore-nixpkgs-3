From: "oyren" <oyren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Write: init at 2.0.9 from Styluslabs
Date: Wed, 04 Jul 2018 17:34:05 +0000
Message-ID: <42574.c402531946@nixpkgs.nixlore.dev>
In-Reply-To: <42574@nixpkgs.nixlore.dev>
References: <42574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42574#issuecomment-402531946
X-GitHub-Login: oyren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm 
'Your main problem is you merged master into your development branch.'
This will never happen again, next time I will create a branch and thanks for your help.

But I got stucked :(.
As you said I did a git checkout whiteout problems.
If I do git rebase -i origin/master, vim open's the file 'git-rebase-todo' whit noop in it.
So I wrote the following into the file:
> reword a6a21c4
> squash aa3ed30
> squash 3d9305d
> squash 2f8d63e
> squash fa660f5
> squash 0f0bc74
> squash e97ca5a
> squash af8bebe
> squash ccfaf49
> squash 9936a44
> squash 4348cb0
> squash ba5500d
> squash 8fa0c34
> squash deff906
> squash 4d181834214

Saved and closed the file and get the following error's:
error: commit aa3ed30e5f57d5d4c3ced7a7cb7fb7f77c2ea964 is a merge but no -m option was given.
error: could not rename '.git/rebase-merge/message-squash' to '.git/rebase-merge/message'

Maybe I should Close this PR and do a new one?
