From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hyper-V triggered shutdown does not work
Date: Thu, 01 Mar 2018 00:18:36 +0000
Message-ID: <35902.c369430103@nixpkgs.nixlore.dev>
In-Reply-To: <35902@nixpkgs.nixlore.dev>
References: <35902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35902#issuecomment-369430103
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   virtualisation.hypervGuest.enable was not available in 17.09
>   So, this seems like a regression.

We are using 17.09 but with the HyperV bits backported - that explains it.

Are you using the latest kernel or 4.9?
