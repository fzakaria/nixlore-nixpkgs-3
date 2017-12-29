From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] [RFC] Neovim wrapper
Date: Fri, 29 Dec 2017 14:57:59 +0000
Message-ID: <32657.c354456110@nixpkgs.nixlore.dev>
In-Reply-To: <32657@nixpkgs.nixlore.dev>
References: <32657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32657#issuecomment-354456110
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems to work here so setting this to RFC, hopefully others can test it too.
in neovim 0.2.2, one can set g:clipboard so the current patch
`sed -i -e "s|'xsel|'${xsel}/bin/xsel|" $out/share/nvim/runtime/autoload/provider/clipboard.vim`
could be replaced too.
