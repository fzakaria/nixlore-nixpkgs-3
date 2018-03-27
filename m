From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mastodon
Date: Tue, 27 Mar 2018 18:18:28 +0000
Message-ID: <24600.c376624583@nixpkgs.nixlore.dev>
In-Reply-To: <24600@nixpkgs.nixlore.dev>
References: <24600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24600#issuecomment-376624583
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made the mistake to take a break in the development. In that time, Nixpkgs moved considerably as well as Mastodon. The package doesn't even build anymore.

This might be too complex for my current state of knowledge of Ruby and Node. I give up.

I rebased my progress ontop of `nixos-unstable` and added a minor fix. Maybe someone else has luck with it:

https://github.com/erictapen/nixpkgs/tree/mastodon

If I ever try to package a Fediverse app again, I may try [Pleroma](https://git.pleroma.social/pleroma/pleroma), which seems to be more leightweight.
