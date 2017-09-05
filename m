From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add basic kernel tests
Date: Tue, 05 Sep 2017 16:11:24 +0000
Message-ID: <28988.rc137035848@nixpkgs.nixlore.dev>
In-Reply-To: <28988.rc137027595@nixpkgs.nixlore.dev>
References: <28988@nixpkgs.nixlore.dev> <28988.rc137027595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28988#discussion_r137035848
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
> @@ -91,6 +91,9 @@ in rec {
>          (all nixos.tests.keymap.neo)
>          (all nixos.tests.keymap.qwertz)
>          (all nixos.tests.plasma5)
> +        (all nixos.tests.kernel-copperhead)

I will take it back out - I do think we should somehow define what is "release-critical" and write tests for all these things... I just started putting out tests for stuff I use yesterday, more to come :)
