From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for wrapQtAppsHook
Date: Mon, 21 Oct 2019 10:16:42 +0000
Message-ID: <65399.c544449041@nixpkgs.nixlore.dev>
In-Reply-To: <65399@nixpkgs.nixlore.dev>
References: <65399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65399#issuecomment-544449041
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I've needed to use `"\"\${qtWrapperArgs[@]}\""`, which I assume is what you meant. I've been saving some PRs for after I figure out how to get rid of that. Seems like an escaping issue we should be able to fix.

Oops, guess I misspelled. Updated the example.
I've actually suggested this a while ago so there's examples in nixpkgs that work fine
* https://github.com/NixOS/nixpkgs/blob/c9b85da380d4c15e3bec8b7d2124455e0fbae423/pkgs/applications/networking/browsers/webmacs/default.nix#L32

Then afterwards documented it for gtk.
