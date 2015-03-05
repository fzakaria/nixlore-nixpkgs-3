From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking version on the channel
Date: Thu, 05 Mar 2015 15:08:58 +0000
Message-ID: <3609.c77380003@nixpkgs.nixlore.dev>
In-Reply-To: <3609@nixpkgs.nixlore.dev>
References: <3609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3609#issuecomment-77380003
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat, where does the assumption that tags don't move come from? IMHO, in a version control system like `git` that supports operations like `git rebase -i` and `git filter-branch` it's quite natural to assume that tags _can_ move.

I've force-pushed tags to designate a certain (transient) state of a repository before, and I am not aware of any trouble this might cause. Why would other repositories care about that?
