From: "CathalMullan" <CathalMullan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/terminfo: gate initrd entries on shell
Date: Mon, 21 Dec 2026 14:14:30 +0000
Message-ID: <600125.c7914935356@nixpkgs.nixlore.dev>
In-Reply-To: <600125@nixpkgs.nixlore.dev>
References: <600125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600125#issuecomment-7914935356
X-GitHub-Login: CathalMullan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`less`  was handled in https://github.com/NixOS/nixpkgs/pull/599996, so now this PR should remove `ncurses` entirely from initrd.
