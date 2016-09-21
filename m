From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update vim_configurable to vim 8.0005
Date: Wed, 21 Sep 2016 19:24:48 +0000
Message-ID: <18801.c248716129@nixpkgs.nixlore.dev>
In-Reply-To: <18801@nixpkgs.nixlore.dev>
References: <18801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18801#issuecomment-248716129
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@winksaville You can remove the `optional` call to always apply the patch, I can take a look if you can't figure it out but I'm not sure if I'll have time today.

https://github.com/winksaville/nixpkgs/blob/08d7cfa4203dd5adc8b98979ab085a8a100c3f34/pkgs/applications/editors/vim/configurable.nix#L76
