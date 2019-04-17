From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtualbox: 5.2.28 -> 6.0.6
Date: Wed, 17 Apr 2019 12:29:27 +0000
Message-ID: <53120.c484062109@nixpkgs.nixlore.dev>
In-Reply-To: <53120@nixpkgs.nixlore.dev>
References: <53120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53120#issuecomment-484062109
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even when there's a from-source build in nixpkgs, it should be built by Hydra and available from cache.nixos.org.

This currently isn't working for virtual box with extension pack enabled, as IIRC its license forbids redistribution of the extpack itself, but for the non-extpack variant it should be in the cache.
