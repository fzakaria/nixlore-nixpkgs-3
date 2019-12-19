From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.Babel: Fix use of glibcLocales, skip musl tests
Date: Thu, 19 Dec 2019 01:17:23 +0000
Message-ID: <75676.c567285593@nixpkgs.nixlore.dev>
In-Reply-To: <75676@nixpkgs.nixlore.dev>
References: <75676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75676#issuecomment-567285593
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I mean that if `C.UTF-8` is used as a locale instead of `en_US.UTF-8`, you probably don't have to pass `glibcLocales` as a build input.

@zimbatm Ah. That does not work for me, I had already tried that here: https://github.com/NixOS/nixpkgs/issues/74904#issuecomment-565866009

---

It remains unclear to me why the PR doesn't work on ofborg but does on my machine.
