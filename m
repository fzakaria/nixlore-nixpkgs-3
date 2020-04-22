From: "kira-bruneau" <kira-bruneau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texlab: 1.10.0 -> 2.0.0
Date: Wed, 22 Apr 2020 16:12:08 +0000
Message-ID: <85700.c617877044@nixpkgs.nixlore.dev>
In-Reply-To: <85700@nixpkgs.nixlore.dev>
References: <85700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85700#issuecomment-617877044
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Yes, I do think it's a sensible default behviour, texlab is clear about that the fact that it requires a TeX distribution when you first start it without one installed (even though it doesn't completely prevent usage), so I think we should provide one by default.

The same thing is done for:

- asciidoc
- ipe
- pidgin-latex
- sphinxcontrib-tikz
- texmacs

and if the user really wanted, they could use `texlab-unwrapped`.
