From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Option hardware.amdHybridGraphics.disable does not work
Date: Wed, 23 Nov 2016 09:27:18 +0000
Message-ID: <19775.c262466487@nixpkgs.nixlore.dev>
In-Reply-To: <19775@nixpkgs.nixlore.dev>
References: <19775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19775#issuecomment-262466487
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, GRUB with the `outb` hacks is probably the easier option. It took me a lot of fiddling to get where I am with it, and it doesn't actually provide any tangible benefits over GRUB as far as I can tell.
