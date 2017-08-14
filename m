From: "taktoa" <taktoa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package 'yi' is broken
Date: Mon, 14 Aug 2017 02:24:49 +0000
Message-ID: <28248.c322086419@nixpkgs.nixlore.dev>
In-Reply-To: <28248@nixpkgs.nixlore.dev>
References: <28248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28248#issuecomment-322086419
X-GitHub-Login: taktoa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For posterity:
```
yi-core            = super.yi-core_0_14_0;
yi-frontend-vty    = super.yi-frontend-vty_0_14_0;
yi-fuzzy-open      = super.yi-fuzzy-open_0_14_0;
yi-ireader         = super.yi-ireader_0_14_0;
yi-keymap-cua      = super.yi-keymap-cua_0_14_0;
yi-keymap-emacs    = super.yi-keymap-emacs_0_14_0;
yi-keymap-vim      = super.yi-keymap-vim_0_14_0;
yi-language        = super.yi-language_0_14_0;
yi-misc-modes      = super.yi-misc-modes_0_14_0;
yi-mode-haskell    = super.yi-mode-haskell_0_14_0;
yi-mode-javascript = super.yi-mode-javascript_0_14_0;
yi-snippet         = super.yi-snippet_0_14_0;
```
