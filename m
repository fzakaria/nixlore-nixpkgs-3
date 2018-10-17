From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: System git version suffix is not computed correctly when nixpkgs is a git worktree
Date: Wed, 17 Oct 2018 21:44:05 +0000
Message-ID: <48539.c430800470@nixpkgs.nixlore.dev>
In-Reply-To: <48539@nixpkgs.nixlore.dev>
References: <48539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48539#issuecomment-430800470
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The set of impure operations allowed during evaluation is very limited, executing commands isn't one of those (and shouldn't be IMHO).
