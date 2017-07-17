From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchnixpkgs: init
Date: Mon, 17 Jul 2017 18:45:22 +0000
Message-ID: <26802.c315845346@nixpkgs.nixlore.dev>
In-Reply-To: <26802@nixpkgs.nixlore.dev>
References: <26802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26802#issuecomment-315845346
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not entirely happy with this either, the main idea behind this was making it easier to apply patches on top of nixpkgs. What do you think of the idea of adding some sort of support for patches to nix-channel or nixpkgs itself?

I think it would we really nice if it was possible to do something like this, to apply some changes on top of a channel without having to maintain and rebase my own git branch.

```
curl -o ~/.nixpkgs/patches/pr-26802.patch https://github.com/NixOS/nixpkgs/commit/1fa8d8d87a55914bdae8a3e56166fcfb510afd94.patch
```
