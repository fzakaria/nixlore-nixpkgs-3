From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: TexLive is outdated
Date: Mon, 03 Jul 2017 20:15:43 +0000
Message-ID: <27086.c312726193@nixpkgs.nixlore.dev>
In-Reply-To: <27086@nixpkgs.nixlore.dev>
References: <27086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27086#issuecomment-312726193
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It adds `repstopdf` link unconditionally even if `epstopdf` doesn't exist?

I am not sure that hacking a `repstopdf` package with a single symlink into `texlive` package set is worse (I just install it in addition to some combined TeXLive expression)
