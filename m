From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix the error of making symlink in setupCompilerEnvironmentPhase.
Date: Tue, 05 May 2020 06:06:04 +0000
Message-ID: <84985.c623871980@nixpkgs.nixlore.dev>
In-Reply-To: <84985@nixpkgs.nixlore.dev>
References: <84985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84985#issuecomment-623871980
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@junjihashimoto Have you worked on this at all recently?

I'm not sure what should be done about this.

As I said above, it seems like this issue was caused by @Infinisil in #78738, but @Infinisil hasn't responded.

@junjihashimoto Would reverting the commit from #78738 (55a8169 or 8d4509e) fix this problem for you?  If so, maybe we should do that until @Infinisil has time to respond here.
