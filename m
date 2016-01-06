From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to open fglrx_dri.so
Date: Wed, 06 Jan 2016 00:21:00 +0000
Message-ID: <11740.c169176687@nixpkgs.nixlore.dev>
In-Reply-To: <11740@nixpkgs.nixlore.dev>
References: <11740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11740#issuecomment-169176687
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Seems like an overwhelmingly large task.

Welcome to the world of developing nix expressions where every path should be checked for purity. :)

> So far NixOS has been the most painful distro I have used in terms of configuration.

But it is improving and has huge potential. I was a distro shuffler for about two years. Then I dug in, read documentation, studied and gained enough skills to get by.

> Why does the xserver not handle things for glxinfo

If you look at the builder for glxinfo you will see that it is a small stand alone program. Look at the source code for glxinfo if you want to understand how it works.
