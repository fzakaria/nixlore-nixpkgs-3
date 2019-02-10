From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxipng: 2.1.8 -> 2.2.0
Date: Sun, 10 Feb 2019 13:07:22 +0000
Message-ID: <55072.c462131381@nixpkgs.nixlore.dev>
In-Reply-To: <55072@nixpkgs.nixlore.dev>
References: <55072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55072#issuecomment-462131381
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's [some issue](https://nix-cache.s3.amazonaws.com/log/j4mvn17qlkrfl1d534bld9c6w425cl8h-oxipng-2.2.0.drv).  My guess is that CloudFlare wasn't being careful enough about portability, as I've [seen that happen already](https://github.com/cloudflare/lua-aho-corasick/issues/12).
