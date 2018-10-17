From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System git version suffix is not computed correctly when nixpkgs is a git worktree
Date: Wed, 17 Oct 2018 22:44:59 +0000
Message-ID: <48539.c430815273@nixpkgs.nixlore.dev>
In-Reply-To: <48539@nixpkgs.nixlore.dev>
References: <48539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48539#issuecomment-430815273
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed. I looked at the lib code a bit more last night, as well as how git worktrees work. It should be fairly straightforward to support this scenario without invoking `git`. I'll try to get to this in the next few days.
