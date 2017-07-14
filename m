From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stable upstream branch?
Date: Fri, 14 Jul 2017 16:36:49 +0000
Message-ID: <27385.c315406015@nixpkgs.nixlore.dev>
In-Reply-To: <27385@nixpkgs.nixlore.dev>
References: <27385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27385#issuecomment-315406015
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the discussion! Closing now because it seems like it is actually safe to start a long-lived branch from any of the release branches. Some special action will be needed to upgrade to the following release but it will only take a few carefully chosen git commands.

I agree the 'stable' branch is not fundamentally needed, just a potential convenience that could be adopted at any time.
