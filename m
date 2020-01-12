From: "ciil" <ciil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rstudio: use qt5's mkDerivation
Date: Sun, 12 Jan 2020 01:10:40 +0000
Message-ID: <74381.r341548410@nixpkgs.nixlore.dev>
In-Reply-To: <74381@nixpkgs.nixlore.dev>
References: <74381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74381#pullrequestreview-341548410
X-GitHub-Login: ciil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Yeah, if you `echo $PATH` in the originally wrapped version leads to gnumake being appended twice. I don't see any obvious way to resolve this now and would rather (now that I finally got around to testing) see this merged sooner rather than even later.

So, tested and lgtm for what the PR set out to do.

Reviewed-by: ciil <ciil@users.noreply.github.com>
