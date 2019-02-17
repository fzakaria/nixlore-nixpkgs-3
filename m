From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TexLive classico package missing
Date: Sun, 17 Feb 2019 20:43:02 +0000
Message-ID: <21577.c464506369@nixpkgs.nixlore.dev>
In-Reply-To: <21577@nixpkgs.nixlore.dev>
References: <21577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21577#issuecomment-464506369
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think @Mic92's answer explains it all. The reason why classico cannot be included in the texlive upstream is because it's not licensed under a "free software" license. This doesn't mean that we couldn't package it in nixpkgs, but it would not be a part of our texlive package.
