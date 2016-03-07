From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsWithPackages dependency resolution is broken
Date: Mon, 07 Mar 2016 16:34:15 +0000
Message-ID: <12962.c193334558@nixpkgs.nixlore.dev>
In-Reply-To: <12962@nixpkgs.nixlore.dev>
References: <12962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12962#issuecomment-193334558
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would like to use the latest unstable version of everything, and stable versions provide merely a fallback for those attributes that don't exist in the unstable package set (assume such a case exists)

The stable packages are a proper subset of the unstable packages by definition. We should probably just have an "unstable" set so that this is easier in the future.

> Then it would also be nice to have a "stable" package set where unstable packages are used only if they don't have a corresponding release in stable

That's what the default set is.
