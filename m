From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install hang on https://cache.nixos.org/nix-cache-info (SSL issue ?)
Date: Sun, 02 Aug 2015 12:10:55 +0000
Message-ID: <9081.c127020326@nixpkgs.nixlore.dev>
In-Reply-To: <9081@nixpkgs.nixlore.dev>
References: <9081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9081#issuecomment-127020326
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be a location-dependent cloudfront problem. I found a report of a [MTU problem](https://forums.aws.amazon.com/thread.jspa?threadID=121976).
