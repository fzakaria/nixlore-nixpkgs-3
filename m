From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Removed leaveDotGit from fetchgit, since it's broken by design.
Date: Fri, 31 Oct 2014 14:35:06 +0000
Message-ID: <4752.c61268941@nixpkgs.nixlore.dev>
In-Reply-To: <4752@nixpkgs.nixlore.dev>
References: <4752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4752#issuecomment-61268941
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

+1, maybe add a comment why we remove .git and why it can't never be deterministic.
