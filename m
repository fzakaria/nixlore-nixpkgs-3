From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Fix the error of making symlink in setupCompilerEnvironmentPhase.
Date: Sun, 12 Apr 2020 07:41:02 +0000
Message-ID: <84985.c612577065@nixpkgs.nixlore.dev>
In-Reply-To: <84985@nixpkgs.nixlore.dev>
References: <84985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84985#issuecomment-612577065
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same problem. The PR looks fine and interesting and it's probably a very good idea to merge it ... but I don't understand at all what it does, what problem it fixes, and why that problem appears to be specific to Darwin. Even more so, I wonder why no other Darwin users have ever complained about this -- seemingly rather serious -- issue.
