From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mailutils: 2.2 -> 3.2
Date: Sun, 23 Jul 2017 19:19:41 +0000
Message-ID: <27580.c317275604@nixpkgs.nixlore.dev>
In-Reply-To: <27580@nixpkgs.nixlore.dev>
References: <27580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27580#issuecomment-317275604
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fails with sandboxing turned on. I'll have a look if I can fix this right away.

@Mic92 the patch didn't apply, I added an `excludes` param to `fetchpatch`.
