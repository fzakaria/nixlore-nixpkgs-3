From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.xkbOptions doesn't take effect
Date: Thu, 01 Sep 2016 17:20:46 +0000
Message-ID: <18173.c244149229@nixpkgs.nixlore.dev>
In-Reply-To: <18173@nixpkgs.nixlore.dev>
References: <18173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18173#issuecomment-244149229
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mean `services.xserver.xkbOptions`? There is no `nixos` option group.

I'm successfully using `services.xserver.inputClassSections` on the same version (with a few desktop environments), and I don't see why `services.xserver.xkbOptions` should be much different.
