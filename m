From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] musl: provide 'iconv' utility like other libc's
Date: Tue, 01 May 2018 03:15:03 +0000
Message-ID: <39486.c385589628@nixpkgs.nixlore.dev>
In-Reply-To: <39486@nixpkgs.nixlore.dev>
References: <39486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39486#issuecomment-385589628
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I was just trying to get iconv from NetBSD to compile. It definitely looks nontrivial to build (uses the nonstandard __iconv interface).

It would definitely be nice to get a real upstream for iconv.c though. I wonder why Musl does not include it?
