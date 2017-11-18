From: "lprndn" <lprndn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Orange Pi One - ARM install.
Date: Sat, 18 Nov 2017 10:31:37 +0000
Message-ID: <29569.c345433283@nixpkgs.nixlore.dev>
In-Reply-To: <29569@nixpkgs.nixlore.dev>
References: <29569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29569#issuecomment-345433283
X-GitHub-Login: lprndn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello,

Tried again this week, everything is working nicely thanks to samueldr's derivation.
In case it can help anyone, I had to install Nix on Armbian and build my own sd image with custom kernel. It doesn't take that much time if you use dezgeg's binary cache. I also had to limit binary-caches-parallel-connections to avoid crashes.

So thank you everybody ;),

Bye,
