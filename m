From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Introduce concept of NixOS support states
Date: Sat, 04 Aug 2018 15:29:32 +0000
Message-ID: <23590.rc207711465@nixpkgs.nixlore.dev>
In-Reply-To: <23590.rc207709942@nixpkgs.nixlore.dev>
References: <23590@nixpkgs.nixlore.dev> <23590.rc207709942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23590#discussion_r207711465
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.version-state.nix b/.version-state.nix
> @@ -0,0 +1,4 @@
> +# See nixos/doc/manual/development/releases.xml, subsection "After the final release time"
> +{
> +  state = "supported";
> +}

Should it be in the `nixos` folder, if it also affects the Darwin channels and stable channels used outside NixOS? (Even though this PR doesn't add anything for those right now)
