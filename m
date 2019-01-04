From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nsd: Don't override bind via nixpkgs.config
Date: Fri, 04 Jan 2019 09:06:35 +0000
Message-ID: <53365.c451389799@nixpkgs.nixlore.dev>
In-Reply-To: <53365@nixpkgs.nixlore.dev>
References: <53365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53365#issuecomment-451389799
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aszlig Thanks for the patch. I wasn't even aware of these DNSSEC changes :/

This should have never be done that way and your patch corrects it. Therefore I am happy with merging.

I don't think that this change will break anything. However my hoster does not support DNSSEC so lets wait for @pngwjpgh testing it.
