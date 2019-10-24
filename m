From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimacs: init at 2016-03-24
Date: Thu, 24 Oct 2019 20:19:12 +0000
Message-ID: <69130.c546085619@nixpkgs.nixlore.dev>
In-Reply-To: <69130@nixpkgs.nixlore.dev>
References: <69130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69130#issuecomment-546085619
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please add `andrep/vimacs` to `vim-plugin-names`.  This is what causes it to appear in `generated.nix`.

Why add `set nopaste` and `inoremap <C-c> <C-l>`?  (What is it about nix/nixpkgs that requires this here instead of either upstream on in users' configs?)

I was able to build and use this on NixOS.

Thanks!
