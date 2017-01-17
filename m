From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Tue, 17 Jan 2017 15:47:07 +0000
Message-ID: <21734.c273206889@nixpkgs.nixlore.dev>
In-Reply-To: <21734@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#issuecomment-273206889
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> that's because I wasn't using _propagated_buildinputs

Yeah, I know that feeling

> is just a side effect

Well, side effects should never be “just” sideeffects.

“It prefetches stuff. Oh, by the way, it also overwrites code in the repository.”
