From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: taskwarrior3
Date: Mon, 28 Dec 2026 01:45:41 +0000
Message-ID: <608140.c8135888647@nixpkgs.nixlore.dev>
In-Reply-To: <608140@nixpkgs.nixlore.dev>
References: <608140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608140#issuecomment-8135888647
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, interesting. Currently running nix-bisect but it takes a while, this sounds almost certainly like the issue.

I'd seen that behavior change in the rust changelog at some point but didn't click (and didn't immediately note it as a potential nix breakage issue). Makes sense why we have a new build failure with no package updates.

I agree this workaround doesn't exactly resonate as the *right* way to fix this; I don't see any issues upstream but may raise something after I dig around a little more.
