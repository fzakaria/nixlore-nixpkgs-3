From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnvim: init at 0.1.5
Date: Wed, 18 Sep 2019 11:38:10 +0000
Message-ID: <69020.c532645535@nixpkgs.nixlore.dev>
In-Reply-To: <69020@nixpkgs.nixlore.dev>
References: <69020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69020#issuecomment-532645535
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto I think so too, so should we change the neovim-qt derivation to have a separate unwrapped package? Neovim has quite a lot of GUIs, so it would be nice to have a consistent structure.

I didn't know of the `leaveDotGit` parameter, nice to know!

(Also, damn you are fast)
