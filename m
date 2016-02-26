From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixes default pager environment
Date: Fri, 26 Feb 2016 10:50:49 +0000
Message-ID: <13470.c189219589@nixpkgs.nixlore.dev>
In-Reply-To: <13470@nixpkgs.nixlore.dev>
References: <13470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13470#issuecomment-189219589
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't agree the removing `$PAGER` is an improvement. Sure, many programs may default to `less`, but I don't see how an unpredictable per-program default is better than a predictable global default.
