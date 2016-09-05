From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libEGL.so.1: undefined reference to `wl_proxy_*`
Date: Mon, 05 Sep 2016 15:04:03 +0000
Message-ID: <16779.c244767080@nixpkgs.nixlore.dev>
In-Reply-To: <16779@nixpkgs.nixlore.dev>
References: <16779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16779#issuecomment-244767080
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@larkery (and maybe this applies to `ghc-vis`, @remysucre) at least for me, removing the "cached" `taffybar` executable (`rm ~/.cache/taffybar/taffybar*`) and letting it recompile took care of it for me.
