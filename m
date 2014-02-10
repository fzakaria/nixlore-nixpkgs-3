From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: git-annex missing depend on a specific version of git
Date: Mon, 10 Feb 2014 20:16:17 +0000
Message-ID: <1725.c34677073@nixpkgs.nixlore.dev>
In-Reply-To: <1725@nixpkgs.nixlore.dev>
References: <1725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1725#issuecomment-34677073
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@the-kenny, I'm not sure that a wrapper is the best choice to solve this problem. For starters, people usually don't run `git-annex`, they run `git annex`. Wrapping the `git-annex` binary feels like it's too late in the food chain. It would probably work, but I'd be happier if we can make git-annex work without relying on $PATH in the first place.
