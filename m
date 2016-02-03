From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udev service: restart on rules change
Date: Wed, 03 Feb 2016 13:03:20 +0000
Message-ID: <12797.c179217582@nixpkgs.nixlore.dev>
In-Reply-To: <12797@nixpkgs.nixlore.dev>
References: <12797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12797#issuecomment-179217582
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar We do sometimes do reload instead of restart, check out nixos/modules/system/activation/switch-to-configuration.pl
