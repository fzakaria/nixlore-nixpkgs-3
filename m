From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [19.09] chromedriver: 80.0.3987.16 -> 81.0.4044.69
Date: Wed, 02 Sep 2020 21:15:43 +0000
Message-ID: <85351.c686008770@nixpkgs.nixlore.dev>
In-Reply-To: <85351@nixpkgs.nixlore.dev>
References: <85351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85351#issuecomment-686008770
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this still relevant, or could it be closed? (I stumbled upon it while looking for chromedriver PRs)

It's not relevant _to me_ anymore, as I've moved on to NixOS 20.03 and later even to unstable.

But as there still might be users of NixOS 19.09 and as this might still be relevant to _them_, I've left the PR open. I've just checked and this PR would still bring the chromedriver version in that channel in sync with the chromium version there. (Though, that chromium version is now marked as insecure, so I don't know how much that's worth.)
