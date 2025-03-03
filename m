From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Possible to exclude some package from environment.systemPackages?
Date: Mon, 03 Mar 2025 13:40:39 +0000
Message-ID: <32405.c2694431299@nixpkgs.nixlore.dev>
In-Reply-To: <32405@nixpkgs.nixlore.dev>
References: <32405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32405#issuecomment-2694431299
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be really good to just have any way of removing things from the environment.systemPackages. A second list which gets subtracted from the first, an optional filter function, the attrset, ... From my point of view, having any mechanism already would be splendid. If we can not agree on an API for that, heck, lets make a hidden option for it, declare it unstable and be good with it. Just having any means of achieving this, short of forking nixpkgs, would be splendid!
