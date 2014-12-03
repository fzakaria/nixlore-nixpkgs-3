From: "aroben" <aroben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Github does not highlight Nix anymore
Date: Wed, 03 Dec 2014 16:23:39 +0000
Message-ID: <5109.c65438669@nixpkgs.nixlore.dev>
In-Reply-To: <5109@nixpkgs.nixlore.dev>
References: <5109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5109#issuecomment-65438669
X-GitHub-Login: aroben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> then again, https://github.com/NixOS/nixpkgs/blob/master/default.nix doesn't get highlighted and that's tiny...

Looks like we forgot to invalidate some caches. That should be fixed now.

> the online editor seems to be using the old highlighter, any way to update that? It has problems with complex embedded strings.

We're looking into making the editor use the same grammars as the rest of the site. Thanks for pointing it out.
