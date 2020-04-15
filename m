From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] maintainers: document new maintainers and team changes
Date: Wed, 15 Apr 2020 12:43:29 +0000
Message-ID: <85247.c614015612@nixpkgs.nixlore.dev>
In-Reply-To: <85247@nixpkgs.nixlore.dev>
References: <85247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85247#issuecomment-614015612
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sometimes people commit patches via the web UI

Those commits will be signed by GitHub, which we can treat as GitHub saying that the owner of the GitHub account made the commit. So we could (and should IMO) definitely check that a commit was signed by the either the person’s own key or by GitHub if there’s a key listed in maintainers.nix for the committer email.
