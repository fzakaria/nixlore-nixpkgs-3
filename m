From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sil: init at 1.3.0
Date: Sat, 10 Feb 2018 13:28:14 +0000
Message-ID: <34600.c364653775@nixpkgs.nixlore.dev>
In-Reply-To: <34600@nixpkgs.nixlore.dev>
References: <34600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34600#issuecomment-364653775
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, weird, I definitely don't get that. I'm building with `nix-build -I nixpkgs=/path/to/my/fork -A sil`, which seems to work fine.

I've added `stripRoot=false`, which doesn't seem to affect buildability for me, but maybe will fix it.
