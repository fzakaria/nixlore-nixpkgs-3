From: "ibrahimsag" <ibrahimsag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: add mechanism which lustrates all impurities from /
Date: Thu, 18 Aug 2016 19:53:13 +0000
Message-ID: <17784.c240836823@nixpkgs.nixlore.dev>
In-Reply-To: <17784@nixpkgs.nixlore.dev>
References: <17784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17784#issuecomment-240836823
X-GitHub-Login: ibrahimsag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i just scped and bashed it.

i wasn't using user data because nixos-install was popping up a new root password prompt. i just continued from there.

If it matters how i came to use this,
I was using nixos-infect,  @elitak worked a lot to get it into shape, but afaics nixos-install is broken.
Today, nixos-install decided to build everything from scratch instead of downloading cached versions. including kernel. which kept failing on me because of insufficient resources.
