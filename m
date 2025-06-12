From: "averyvigolo" <averyvigolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: pi-hole
Date: Thu, 12 Jun 2025 09:36:48 +0000
Message-ID: <61617.c2965883830@nixpkgs.nixlore.dev>
In-Reply-To: <61617@nixpkgs.nixlore.dev>
References: <61617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61617#issuecomment-2965883830
X-GitHub-Login: averyvigolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it's now available in unstable as `pihole` and `pihole-ftl`, check out the module under `services.pihole-ftl` to get it setup easily. Be aware I'm still ironing out a couple of kinks, but it should work for most usecases!

Been a long time coming, sorry for the wait 😅 

And thanks to everyone who contributed alternative options here!
