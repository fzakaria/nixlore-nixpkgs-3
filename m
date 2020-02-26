From: "bb010g" <bb010g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] git-my: init at 1.1.2
Date: Wed, 26 Feb 2020 05:27:44 +0000
Message-ID: <71378.c591246101@nixpkgs.nixlore.dev>
In-Reply-To: <71378@nixpkgs.nixlore.dev>
References: <71378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71378#issuecomment-591246101
X-GitHub-Login: bb010g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`darcs-to-git` doesn't have a maintainer & `hubUnstable` is currently `throw "use gitAndTools.hub instead"`.

`fast-export` is @koral, `git-remote-gcrypt` is @ellis & @montag451, and `top-git` is @MarcWeber.

If they're fine with the renames & aliasing, then this shouldn't need to split?
