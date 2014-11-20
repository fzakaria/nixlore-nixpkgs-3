From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create a networking.proxy option
Date: Thu, 20 Nov 2014 20:28:23 +0000
Message-ID: <5058.c63873923@nixpkgs.nixlore.dev>
In-Reply-To: <5058@nixpkgs.nixlore.dev>
References: <5058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5058#issuecomment-63873923
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello, while working on gnome3-14 for nix, you still have time (and courage :) to answer in other threads, nice! 

> The idea is good, but I think with an option like that the user expects the proxy to be system-wide and not only for nix.

What do you mean by system-wide?
It is system-wide for me (because it results in /etc/profile), what did I miss?

>  Also I feel networking.envVars is wrong, should mention it's for proxy.

Right!
Will fix.

Thanks
