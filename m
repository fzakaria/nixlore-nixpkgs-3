From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox sync module broken (fails to build)
Date: Thu, 25 May 2017 14:45:59 +0000
Message-ID: <25530.c304028554@nixpkgs.nixlore.dev>
In-Reply-To: <25530@nixpkgs.nixlore.dev>
References: <25530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25530#issuecomment-304028554
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh 
> you last touched syncserver. Are you maintaining it or can we drop it?

I stopped maintaining it as I noticed that I needed to package the "firefox account" as well in order to have a truly self-hosted service.

Thus I am totally fine if we drop it, as I am not going to package "firefox account" services anytime soon.

Having an expression which depends on an external service to access a service which is self-hosted sounds entirely pointless from my point of view.
