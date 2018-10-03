From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Document make-channel.nix
Date: Wed, 03 Oct 2018 06:33:25 +0000
Message-ID: <47679.rc222196892@nixpkgs.nixlore.dev>
In-Reply-To: <47679.rc222112523@nixpkgs.nixlore.dev>
References: <47679@nixpkgs.nixlore.dev> <47679.rc222112523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47679#discussion_r222196892
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-channel.nix b/nixos/lib/make-channel.nix
> @@ -1,3 +1,7 @@
> +/* Build a channel tarball. These contain, in addition to the nixpkgs
> + * expressions themselves, files that indicate the version of nixpkgs
> + * that they represent. This only seems to be used by Travis.

You were probably listening to [Rae & Christian](https://genius.com/Rae-and-christian-travis-lyrics) ;)
