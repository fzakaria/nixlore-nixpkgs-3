From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitcoin: add support for altcoins, add litecoin, namecoin and dogecoin, add nixos module
Date: Thu, 23 Jan 2014 19:56:18 +0000
Message-ID: <1375.c33161895@nixpkgs.nixlore.dev>
In-Reply-To: <1375@nixpkgs.nixlore.dev>
References: <1375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1375#issuecomment-33161895
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with how Ruby does it, but the generic python builder in development/python-modules/generic could be a model (hopefully much much simpler in this case).

So I guess the two leading options are to do something like Ruby or Python, or to just let there be some duplicated code?
