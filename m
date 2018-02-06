From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] musl-cross, native-musl, cross fixes, oh my!
Date: Tue, 06 Feb 2018 13:04:15 +0000
Message-ID: <34645.rc166288932@nixpkgs.nixlore.dev>
In-Reply-To: <34645.rc166189705@nixpkgs.nixlore.dev>
References: <34645@nixpkgs.nixlore.dev> <34645.rc166189705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34645#discussion_r166288932
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/musl-cross.nix b/musl-cross.nix
> @@ -0,0 +1,5 @@
> +{ src ? ./default.nix }:

Oh no! This was just for my testing--especially early on before recent improvements -- to avoid error-prone and/or long nix incantations.  This should 0% be merged anywhere, I'll drop it sorry.
