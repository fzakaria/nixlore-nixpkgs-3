From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] picom: add withDebug option
Date: Sun, 17 Jan 2021 16:42:04 +0000
Message-ID: <85490.r570074043@nixpkgs.nixlore.dev>
In-Reply-To: <85490@nixpkgs.nixlore.dev>
References: <85490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85490#pullrequestreview-570074043
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Diff wise LGTM.

> Also, I'm still not quite sure if debug is the right/best argument name or if it should be withDebug or enableDebug. I'm happy to change it, but I would like it to follow some generic guideline if there exists one for this kind of arguments..

I think `withDebug` is better, but I also don't know if there is a guideline for it.

Reviewed-by: thiagokokada <thiagokokada@users.noreply.github.com>
