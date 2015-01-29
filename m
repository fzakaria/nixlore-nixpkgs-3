From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] rename gcc-wrapper to cc-wrapper and make compatible with clang
Date: Thu, 29 Jan 2015 20:27:22 +0000
Message-ID: <5676.c72097847@nixpkgs.nixlore.dev>
In-Reply-To: <5676@nixpkgs.nixlore.dev>
References: <5676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5676#issuecomment-72097847
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems this PR brings no significant problems. I looked at a dozen "failures" from http://hydra.nixos.org/eval/1171905. For all of them, either they fail on master or I can't reproduce them, at least on later staging cfb29ab88 (many of those are because of qt5 fail, but that works for me).

That jobset is probably no longer needed. Otherwise it will likely continue building new things, as it follows @gridaphobe's master. Hydra.nixos.org is overloaded as it is...
