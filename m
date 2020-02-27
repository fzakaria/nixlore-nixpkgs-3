From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] python37Packages.starlette: 0.13 -> 0.12.9
Date: Thu, 27 Feb 2020 23:41:07 +0000
Message-ID: <81055.c592233603@nixpkgs.nixlore.dev>
In-Reply-To: <81055@nixpkgs.nixlore.dev>
References: <81055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81055#issuecomment-592233603
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Related question. Do changes on release-20.03 eventually get merged back into master?

unidirectional. Changes are applied to master, then cherry-picked to release

When there's a enough divergence, it may be difficult to backport.

Unless the issue doesn't manifest in master, then there's no reason to do a commit to master first. But this is not the case with this PR.
