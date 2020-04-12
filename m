From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix the error of making symlink in setupCompilerEnvironmentPhase.
Date: Sun, 12 Apr 2020 02:34:13 +0000
Message-ID: <84985.r391816048@nixpkgs.nixlore.dev>
In-Reply-To: <84985@nixpkgs.nixlore.dev>
References: <84985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84985#pullrequestreview-391816048
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I'd like to merge this in, since it is adding much-needed error messages, and it appears to be fixing a blocking problem for @junjihashimoto.  But I still don't quite get what the problem is, why this solution seems somewhat complicated, and why it only appears on osx.

Maybe we could get another review from someone familiar with the Haskell stuff?  Maybe @Infinisil or @peti?

Reviewed-by: cdepillabout <cdepillabout@users.noreply.github.com>
