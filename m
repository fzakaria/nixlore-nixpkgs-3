From: "ckauhaus" <ckauhaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 75: mcpp-2.7.2: 1 advisory
Date: Wed, 05 Feb 2020 08:10:57 +0000
Message-ID: <68571.c582289568@nixpkgs.nixlore.dev>
In-Reply-To: <68571@nixpkgs.nixlore.dev>
References: <68571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68571#issuecomment-582289568
X-GitHub-Login: ckauhaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mcpp is used in Xorg, souffle, and zeroc-ice. It could be replaced with cpp AFAICT. As this is only a build time dependency and no run time dependency, I would not consider the bloat argument brought forward in 6b866a37fc62321b42a6dd82f058d5c152c1c6e7 as stopper. You need a compiler package as build dependency anyway.
