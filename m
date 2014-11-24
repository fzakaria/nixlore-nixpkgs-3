From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create a networking.proxy option
Date: Mon, 24 Nov 2014 08:49:15 +0000
Message-ID: <5058.c64165353@nixpkgs.nixlore.dev>
In-Reply-To: <5058@nixpkgs.nixlore.dev>
References: <5058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5058#issuecomment-64165353
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How about calling them networking.proxy.default, networking.proxy.http, networking.proxy.https etc.
> Then set e.g. http_proxy to networking.proxy.http or networking.proxy.default or don't set it.

Seems good because that takes into account people that may have more specific configuration.
I'll adapt this then.

## 

Does someone see any other catch?
For example, is the location of `networking.proxy` (inside config/networking.nix) ok or should it be elsewhere?

Cheers,
