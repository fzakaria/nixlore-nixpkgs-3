From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] futhark: stop wrapping the executable
Date: Thu, 16 Apr 2020 01:44:02 +0000
Message-ID: <85308.c614365792@nixpkgs.nixlore.dev>
In-Reply-To: <85308@nixpkgs.nixlore.dev>
References: <85308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85308#issuecomment-614365792
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@athas I believe this was recently changed in the last few months.

Could you either do a `git blame` (or just search nixpkgs PRs for `futhark`) to find out who made that change, and then CC them here so they have a chance to review this?

If they don't give this a review in a week or two, feel free to ping me, and I will merge it in, I guess?  I don't know anything about `futhark`, but your reasoning about providing an unwrapped `futhark` seems reasonable.
