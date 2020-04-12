From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix the error of making symlink in setupCompilerEnvironmentPhase.
Date: Sun, 12 Apr 2020 07:54:14 +0000
Message-ID: <84985.c612578411@nixpkgs.nixlore.dev>
In-Reply-To: <84985@nixpkgs.nixlore.dev>
References: <84985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84985#issuecomment-612578411
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti 

> I wonder why no other Darwin users have ever complained about this -- seemingly rather serious -- issue.

I _think_ the answer to this question is that this issue was introduced by @Infinisil in https://github.com/NixOS/nixpkgs/pull/78738 a few months ago.  Maybe it is a niche enough issue to not occur that much.

Although it would be good to have the comment from the body of https://github.com/NixOS/nixpkgs/pull/78738 actually in the nix code explaining why it is needed.

--------------------------------------

I'd also appreciate if someone like @Infinisil or @Ericson2314 could review this fix from @junjihashimoto.
