From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crawl: fix, update, add console version
Date: Sat, 08 Nov 2014 20:59:44 +0000
Message-ID: <4822.c62278610@nixpkgs.nixlore.dev>
In-Reply-To: <4822@nixpkgs.nixlore.dev>
References: <4822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4822#issuecomment-62278610
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ouch, sorry! (it built fine for me -- I would also test it with nixos-rebuild next time!). AFAIR this would prevent it from being built with Hydra, so can you please add something like `license = licenses.gpl2Plus`?
