From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "haskellPackages.{SC,sc}alendar: nullify to fix ofborg eval"
Date: Wed, 27 Dec 2017 17:20:17 +0000
Message-ID: <33089.c354145933@nixpkgs.nixlore.dev>
In-Reply-To: <33089@nixpkgs.nixlore.dev>
References: <33089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33089#issuecomment-354145933
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even broken packages shouldn't be breaking **evaluation**, I believe.

@vcunat, the package is broken *because* it doesn't evaluate properly. That's the whole point of marking it broken. If it would evaluate, then I would not set `meta.broken = true` for it.
