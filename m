From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixpkgs/NixOS jobset bloat
Date: Sun, 10 Jan 2016 17:24:28 +0000
Message-ID: <12203.c170372657@nixpkgs.nixlore.dev>
In-Reply-To: <12203@nixpkgs.nixlore.dev>
References: <12203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12203#issuecomment-170372657
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> there's little benefit from caching them, but that would be a nontrivial change in nix's core.

Would this essentially require unifying `nix-instantiate` and `nix-store`? I'm not saying that's a reason not to do it; I rather like this idea.
