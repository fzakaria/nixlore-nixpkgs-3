From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] tailscale: init at 0.97-0 [backport 19.09]
Date: Wed, 25 Mar 2020 13:27:58 +0000
Message-ID: <82831.c603838853@nixpkgs.nixlore.dev>
In-Reply-To: <82831@nixpkgs.nixlore.dev>
References: <82831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82831#issuecomment-603838853
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Are you afraid that some packages might break because of the binary metadata change? Sounds like a reasonably small chance to me.
> 
> Can code actually use / branch on that metadata?

I personally don't see a problem here, I thought this was just a curiosity investigation. This will all rebuild anyways because the deriver was changed.
