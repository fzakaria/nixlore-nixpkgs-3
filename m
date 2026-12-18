From: "carterjandrew" <carterjandrew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/tailscale: tailscaled-set does not run on nixos-rebuild switch
Date: Fri, 18 Dec 2026 23:52:35 +0000
Message-ID: <570148.c7856721254@nixpkgs.nixlore.dev>
In-Reply-To: <570148@nixpkgs.nixlore.dev>
References: <570148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570148#issuecomment-7856721254
X-GitHub-Login: carterjandrew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, so I haven't heard back from maintainers. But I've heard in [NixOS Discourse](https://discourse.nixos.org/t/first-nixpkgs-issue-would-love-to-know-if-this-makes-sense/81832/2) that it should be okay for me to write up a PR. I'm going to start with the approach I mentioned in my previous issue but I still have some things about that I'd love some advise on:

1. Where would be a good place to document the dependency cycling issue that's present if we trigger after `multi-user.target`.
2. Would it be worth creating a separate issue for fixing the dependency issue with `tailscale-serve.service`? (My intuition is no because this hopefully will be a pretty small change but I'm green here)
