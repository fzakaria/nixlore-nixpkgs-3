From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [WIP] stdenv: inherit `src.meta` to allow moving most of `meta` into `src.meta`
Date: Sat, 17 Feb 2018 22:48:59 +0000
Message-ID: <35075.c366477170@nixpkgs.nixlore.dev>
In-Reply-To: <35075@nixpkgs.nixlore.dev>
References: <35075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35075#issuecomment-366477170
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. `allowBinary` stashed away. The only TODO left here is https://github.com/NixOS/nixpkgs/pull/35075#issuecomment-366470877. I feel like stealing a patch from #34755 and fixing all the things this breaks using it here. Lets discuss the thing there.
