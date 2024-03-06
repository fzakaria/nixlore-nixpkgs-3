From: "tahuffman1s" <tahuffman1s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Application launcher menu is not updated
Date: Wed, 06 Mar 2024 03:09:52 +0000
Message-ID: <20776.c1979997966@nixpkgs.nixlore.dev>
In-Reply-To: <20776@nixpkgs.nixlore.dev>
References: <20776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20776#issuecomment-1979997966
X-GitHub-Login: tahuffman1s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm having this issue with Plasma 6.0 on the Unstable channel.

Clearing the cache does indeed work for me.
With Plasma 6 run these commands:

rm ~/.cache/ksycoca6_* -rf
kbuildsycoca6
