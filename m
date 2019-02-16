From: "jackTaw88" <jackTaw88@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "git-gui" is not inside gitAndTools.gitFull package
Date: Sat, 16 Feb 2019 12:34:30 +0000
Message-ID: <55071.c464343391@nixpkgs.nixlore.dev>
In-Reply-To: <55071@nixpkgs.nixlore.dev>
References: <55071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55071#issuecomment-464343391
X-GitHub-Login: jackTaw88
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But I think there is a bug here.
> 
> Yeah, I'd double check that `type git` actually points to `~/.nix-profile/bin/git` (should've thought of that before), but if it does then this sure looks like a bug.

Omg :/ my "git" points to /usr/bin/git. I did not installed git. /var/log/apt/history.log not have any git command. I think I have local problems. Sorry about that. :( Thank you for your help.
