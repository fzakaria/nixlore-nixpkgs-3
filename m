From: "garrison" <garrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't overspecify the julia version
Date: Mon, 19 Jan 2015 17:39:24 +0000
Message-ID: <5842.c70532274@nixpkgs.nixlore.dev>
In-Reply-To: <5842@nixpkgs.nixlore.dev>
References: <5842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5842#issuecomment-70532274
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I'm confused.  Are there parts of the julia testsuite that fail under nixpkgs?
> 
> Yes.

As mentioned in PR #5853 (just merged), I got tests working on 0.3.X but was unable to get them to work on 0.2.1. However, the 0.2-release branch is dead (its latest commit was Aug 8) and will receive no more releases.
