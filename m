From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot: init
Date: Thu, 07 Mar 2019 21:53:21 +0000
Message-ID: <56922.c470709619@nixpkgs.nixlore.dev>
In-Reply-To: <56922@nixpkgs.nixlore.dev>
References: <56922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56922#issuecomment-470709619
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought `toString` worked fine on paths, ~except it would try to clone them into the `/nix/store` if written as such... which is what you meant?  (But that feels like a natural semantics in nix to me.)~ EDIT: I was confused now, I guess.  Let me look again later.
