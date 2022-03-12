From: "charlesbaynham" <charlesbaynham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `fetchgit` with `leaveDotGit = true` is still not completely deterministic
Date: Sat, 12 Mar 2022 19:58:45 +0000
Message-ID: <8567.c1065953333@nixpkgs.nixlore.dev>
In-Reply-To: <8567@nixpkgs.nixlore.dev>
References: <8567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8567#issuecomment-1065953333
X-GitHub-Login: charlesbaynham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On the current 20.03 branch there seems to be only 4 packages using `leaveDotGit` (5 in current master).
> 
> Perhaps these can also be removed with a bit more effort? Then perhaps we could remove the flag altogether...

Please don't remove it! There are packages using it other than those in `nixpkgs`.
