From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.setuptools: 36.7.1 -> 38.2.3
Date: Thu, 14 Dec 2017 19:16:10 +0000
Message-ID: <32244.c351808363@nixpkgs.nixlore.dev>
In-Reply-To: <32244@nixpkgs.nixlore.dev>
References: <32244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32244#issuecomment-351808363
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the reference, here is what had been broken when this change has reached master:
https://hydra.nixos.org/eval/1417673?filter=.x86_64-linux&compare=1417366
and here is a recent status:
https://hydra.nixos.org/eval/1418287?filter=.x86_64-linux&compare=1417366
(Of course not all breakage is due to the update.)
