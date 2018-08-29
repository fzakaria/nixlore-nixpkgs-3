From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Deprecate platform aliases
Date: Wed, 29 Aug 2018 22:42:41 +0000
Message-ID: <45717.c417130703@nixpkgs.nixlore.dev>
In-Reply-To: <45717@nixpkgs.nixlore.dev>
References: <45717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45717#issuecomment-417130703
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But I simply don't understand the desire to go and deliberately cause hassle to people using those names.

Simply put, they may not even aware they wrote something sub-par.

I defer to what the deprecation RFC looks like, but if we put in a lower bound on the removal date as @oxij says, then we can prioritize depredations and let users choose a threshold at which to care. If these, say, would never be removed, then they would have lowest priority and could even be muted by default.
