From: "catern" <catern@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] added 'An Anarchist FAQ' (AFAQ) package.
Date: Thu, 28 Dec 2017 18:11:41 +0000
Message-ID: <33141.rc158979807@nixpkgs.nixlore.dev>
In-Reply-To: <33141.patch.7bb6261129c6@nixpkgs.nixlore.dev>
References: <33141@nixpkgs.nixlore.dev> <33141.patch.7bb6261129c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33141#discussion_r158979807
X-GitHub-Login: catern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -1216,7 +1216,7 @@ with pkgs;
>    mpdris2 = callPackage ../tools/audio/mpdris2 { };
>  
>    nfdump = callPackage ../tools/networking/nfdump { };
> -

Unneeded whitespace damage?
