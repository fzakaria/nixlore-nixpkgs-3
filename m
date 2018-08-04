From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Introduce concept of NixOS support states
Date: Sat, 04 Aug 2018 14:30:59 +0000
Message-ID: <23590.rc207709942@nixpkgs.nixlore.dev>
In-Reply-To: <23590.patch.23e033901618@nixpkgs.nixlore.dev>
References: <23590@nixpkgs.nixlore.dev> <23590.patch.23e033901618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23590#discussion_r207709942
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.version-state.nix b/.version-state.nix
> @@ -0,0 +1,4 @@
> +# See nixos/doc/manual/development/releases.xml, subsection "After the final release time"
> +{
> +  state = "supported";
> +}

Oh and this file should probably be in the nixos folder instead
