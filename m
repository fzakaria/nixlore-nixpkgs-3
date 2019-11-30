From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux-testing-drm-next: init at 5.5-2019-11-27
Date: Sat, 30 Nov 2019 12:03:22 +0000
Message-ID: <74717.c559956825@nixpkgs.nixlore.dev>
In-Reply-To: <74717@nixpkgs.nixlore.dev>
References: <74717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74717#issuecomment-559956825
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How do you intend to keep this up to date? cc @NeQuissimus

I was thinking manually however having some automated way would be a good idea, I was just planning to follow new tags @ https://cgit.freedesktop.org/drm/drm/

> I am not a fan of having many testing kernels in nixpkgs. When testing new out-of-tree kernel modules with `nix-review`, I constantly get breakages from `linux-testing.nix`, `linux-libre.nix`. I honestly don't want to have yet another kernel target that breaks...

I'm not too familiar with `nix-review`, I just think this might be a useful kernel for people, maybe if there's somewhere else to put it that's outside of `nixpkgs` that wouldn't be too hard to find/too obscure.
