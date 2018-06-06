From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] netbsd.compat: fix build with musl
Date: Wed, 06 Jun 2018 14:17:18 +0000
Message-ID: <41537.c395084817@nixpkgs.nixlore.dev>
In-Reply-To: <41537@nixpkgs.nixlore.dev>
References: <41537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41537#issuecomment-395084817
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure best way to express these things re:strings, I think this should work though.

I think @orivej are the best way. AFAICT Nixpkgs splicing will rewrite "native" build inputs to buildPackages automatically. If you're referencing it outside of the inputs, buildPackages will accomplish the same thing for you.
