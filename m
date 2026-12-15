From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: remove gold
Date: Tue, 15 Dec 2026 02:23:09 +0000
Message-ID: <597660.c7721046384@nixpkgs.nixlore.dev>
In-Reply-To: <597660@nixpkgs.nixlore.dev>
References: <597660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597660#issuecomment-7721046384
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215022309.1FiJQQUZ9ENwMIRlSY53_gB-QpVONdjGJPNVlVh1ZV8@z>

This should be a pretty easy merge, now that almost all in-tree users are gone.

I have open PRs for all the stragglers, though they will all silently fall back to `ld.bfd` if this is merged first so they aren't dependencies of this PR.
~#600578~, #600559, #600261
