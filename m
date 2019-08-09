From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Properly deprecate types.string
Date: Fri, 09 Aug 2019 10:48:02 +0000
Message-ID: <66346.c519874034@nixpkgs.nixlore.dev>
In-Reply-To: <66346@nixpkgs.nixlore.dev>
References: <66346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66346#issuecomment-519874034
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great! I won’t have time for a review, but we should run all nixos tests to check for obvious problems. If a module has no test, we can’t be expected to do more than a best-effort thing.
