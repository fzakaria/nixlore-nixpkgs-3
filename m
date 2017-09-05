From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add basic kernel tests
Date: Tue, 05 Sep 2017 15:42:35 +0000
Message-ID: <28988.rc137027595@nixpkgs.nixlore.dev>
In-Reply-To: <28988.patch.656ec9de0e7f@nixpkgs.nixlore.dev>
References: <28988@nixpkgs.nixlore.dev> <28988.patch.656ec9de0e7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28988#discussion_r137027595
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
> @@ -91,6 +91,9 @@ in rec {
>          (all nixos.tests.keymap.neo)
>          (all nixos.tests.keymap.qwertz)
>          (all nixos.tests.plasma5)
> +        (all nixos.tests.kernel-copperhead)

The copperhead kernel is in no way supported or release-critical so it shouldn't be part of the tested job.
