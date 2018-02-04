From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/freeradius : init - Added freeradius service
Date: Sun, 04 Feb 2018 17:20:39 +0000
Message-ID: <34587.c362923369@nixpkgs.nixlore.dev>
In-Reply-To: <34587@nixpkgs.nixlore.dev>
References: <34587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34587#issuecomment-362923369
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I pushed fixes according to your very good suggestions. I only have a doubt on the default value for the config directory parameter (see comment).

Also, I changed the `requires` dependency to a `wants` dependency, following discussions [is this PR](https://github.com/NixOS/nixpkgs/pull/34331)
