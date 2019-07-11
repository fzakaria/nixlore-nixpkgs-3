From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cloud-utils: use `qemu-utils` instead of `qemu`
Date: Thu, 11 Jul 2019 14:17:25 +0000
Message-ID: <58471.c510504891@nixpkgs.nixlore.dev>
In-Reply-To: <58471@nixpkgs.nixlore.dev>
References: <58471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58471#issuecomment-510504891
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

only reason I can see is if we want to merge https://github.com/NixOS/nixpkgs/pull/50687 and use it instead? but I haven't looked at it terribly closely. Since this mirrors how others are packaging these bits from qemu, it seems safe to merge to me. (Unless something else in a cloud image is implicitly relying on another binary in the qemu package, but I doubt it)
