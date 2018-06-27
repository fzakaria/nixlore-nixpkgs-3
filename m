From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Completely freezes when shutting down / rebooting / logging out
Date: Wed, 27 Jun 2018 15:51:59 +0000
Message-ID: <40388.c400727176@nixpkgs.nixlore.dev>
In-Reply-To: <40388@nixpkgs.nixlore.dev>
References: <40388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40388#issuecomment-400727176
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok that's unfortunate but not something we can easily fix in Nixpkgs. We can leave this open for future users in hopes of finding a solution.

If you do find the right combination of kernel flags that fixes this, I highly encourage you to contribute to https://github.com/NixOS/nixos-hardware so that other users can benefit. Hopefully the Linux kernel people can figure out a fix for this!
