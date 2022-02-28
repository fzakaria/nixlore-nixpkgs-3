From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers: document new maintainers and team changes
Date: Mon, 28 Feb 2022 23:11:12 +0000
Message-ID: <85247.c1054795779@nixpkgs.nixlore.dev>
In-Reply-To: <85247@nixpkgs.nixlore.dev>
References: <85247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85247#issuecomment-1054795779
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated this PR by rebasing it on latest master, which required converting docbook to markdown, which was done with pandoc.

@SuperSandro2000 Regarding whether CI does these checks, it at least would've done them at some point: https://github.com/NixOS/ofborg/pull/438. Seems like this was not propagated with the move to github actions
