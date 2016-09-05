From: "remysucre" <remysucre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libEGL.so.1: undefined reference to `wl_proxy_*`
Date: Mon, 05 Sep 2016 17:40:43 +0000
Message-ID: <16779.c244791377@nixpkgs.nixlore.dev>
In-Reply-To: <16779@nixpkgs.nixlore.dev>
References: <16779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16779#issuecomment-244791377
X-GitHub-Login: remysucre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I did find both wayland and 1.9 1.11 in `/nix/store`, however I'm not sure how `ghc-vis` is using it or which one it's using since it's a library not a executable (i.e. I just cd'ed into `/nix/store` then grep'ed). I'm also using nixpkg head right now. What would you recommend to do?
