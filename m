From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libEGL.so.1: undefined reference to `wl_proxy_*`
Date: Fri, 09 Sep 2016 11:14:39 +0000
Message-ID: <16779.c245885786@nixpkgs.nixlore.dev>
In-Reply-To: <16779@nixpkgs.nixlore.dev>
References: <16779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16779#issuecomment-245885786
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be useful to find out what version of DRI X11 is using. `glxinfo  | grep DRI`
