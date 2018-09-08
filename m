From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mono-addins: fix build
Date: Sat, 08 Sep 2018 06:49:28 +0000
Message-ID: <46354.c419618272@nixpkgs.nixlore.dev>
In-Reply-To: <46354@nixpkgs.nixlore.dev>
References: <46354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46354#issuecomment-419618272
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This pins the direct mono dependency to mono48, but mono-addins -> gtk-sharp_2_0 -> mono still brings in mono5. (I found out when investigating why this doesn't eval on aarch64).

Thanks for doing something that I should have been doing :smile: 

> Can mono48 and mono5 be mixed at runtime? Did you test that these addins actually work now?

Excellent question, I would think that you could not mix them but I'm not familiar with mono 
(*nudge to the respective maintainers in nixpkgs*). 

As for testing I can say that pinta builds and runs though I'm not sure what it uses the addins for.
