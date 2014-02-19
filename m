From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Which package provides file "foo"
Date: Wed, 19 Feb 2014 15:33:25 +0000
Message-ID: <1751.c35510695@nixpkgs.nixlore.dev>
In-Reply-To: <1751@nixpkgs.nixlore.dev>
References: <1751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1751#issuecomment-35510695
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems Nix has that as well as a convention that packages like git create dummy programs for things like gitk which they could build but don't due to configuration options.

I wouldn't call it a convention. I don't think any package other than `git` does this. (And, personally, I'm not sure I like the fact that git installs the pseudo scripts.)
