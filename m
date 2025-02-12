From: "the-entelechy" <the-entelechy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome Activities icons should appear on app install
Date: Wed, 12 Feb 2025 08:26:10 +0000
Message-ID: <12757.c2652974200@nixpkgs.nixlore.dev>
In-Reply-To: <12757@nixpkgs.nixlore.dev>
References: <12757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12757#issuecomment-2652974200
X-GitHub-Login: the-entelechy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would also like to add for newbies like myself to add lib to the arguments at the top when using the above script like so:
{ config, pkgs, **lib,** ...}:
