From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] shake: fix binary dependency at binary_0_7_2_1
Date: Sat, 07 Jun 2014 19:48:47 +0000
Message-ID: <2828.c45419459@nixpkgs.nixlore.dev>
In-Reply-To: <2828@nixpkgs.nixlore.dev>
References: <2828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2828#issuecomment-45419459
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti OK, it was all because I had added `criterion` to the package set for my `hoogle-local` build.
