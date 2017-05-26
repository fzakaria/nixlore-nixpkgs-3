From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation: information missing on setting up NixOS behind a proxy server
Date: Fri, 26 May 2017 08:18:13 +0000
Message-ID: <26051.c304221719@nixpkgs.nixlore.dev>
In-Reply-To: <26051@nixpkgs.nixlore.dev>
References: <26051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26051#issuecomment-304221719
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was some information on the defunct wiki. You can find it [here](http://web.archive.org/web/20160829175539/https://nixos.org/wiki/Proxies).

Maybe I'm wrong, but your problem is probably that you need to rebuild your system from behind the proxy, which you can't because it would require setting the proxy, which is impossible because the `networking.proxy.default` only has effect after the system is rebuilt.
If this is the case, a workaround is available on the page I linked − but moving it into the manual or at any other place would be much welcome as the wiki is now down.
