From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libEGL.so.1: undefined reference to `wl_proxy_*`
Date: Tue, 27 Sep 2016 13:58:59 +0000
Message-ID: <16779.c249872964@nixpkgs.nixlore.dev>
In-Reply-To: <16779@nixpkgs.nixlore.dev>
References: <16779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16779#issuecomment-249872964
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra can we have a second path with wayland (and without x, if possible) that gets built by hydra? having to build the mesa closure if you want to use wayland is (at least) a bit frustrating :wink: 

i'm not sure what will happen to xwayland, but I _assume_ it should work with a non-x mesa

also that wouldn't really fix the problem but make it less common since x does not move (so fast?) and not many people use wayland (yet)
