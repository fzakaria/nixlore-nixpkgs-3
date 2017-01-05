From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nginx recommends mainline as default branch
Date: Thu, 05 Jan 2017 22:29:13 +0000
Message-ID: <21665.c270776461@nixpkgs.nixlore.dev>
In-Reply-To: <21665@nixpkgs.nixlore.dev>
References: <21665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21665#issuecomment-270776461
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@3noch when back porting security fixes to nixos stable like during our [Vulnerability Roundup](https://github.com/NixOS/nixpkgs/issues/21142)
we prefer to upgrade to patch releases provided by upstream. Those will be probably only provided for the stable release of nginx, while the `mainline` could also contain breaking changes in their updates as far as I understood the release cycle.
