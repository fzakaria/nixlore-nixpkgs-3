From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Create texmf-local directory separate from texmf-dist.
Date: Sun, 24 Mar 2019 01:36:07 +0000
Message-ID: <58030.r218062490@nixpkgs.nixlore.dev>
In-Reply-To: <58030@nixpkgs.nixlore.dev>
References: <58030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58030#pullrequestreview-218062490
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I see no harm in applying this. This should indeed prevent updmap-sys and fmtutil-sys from being ineffective in advanced overrides done by users. It might also be useful if we ever want to do those things in `texlive.combine`.

Reviewed-by: veprbl <veprbl@users.noreply.github.com>
