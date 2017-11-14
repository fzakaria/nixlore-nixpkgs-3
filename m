From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mark packages as broken when their dependencies cannot be met (was font-lock-plus missing from emacsPackages)
Date: Tue, 14 Nov 2017 13:00:30 +0000
Message-ID: <30532.c344251744@nixpkgs.nixlore.dev>
In-Reply-To: <30532@nixpkgs.nixlore.dev>
References: <30532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30532#issuecomment-344251744
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peterhoeg The list is generated automatically, yes, but I've always done a _little_ bit of housekeeping on it.

I'm happy to add testing evaluation of the `emacsPackagesNg` expression to my workflow to keep this sort of thing from happening again; it just hadn't occurred to me.
