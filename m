From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Typed `nixpkgs.config` with Gentoo-like use-flags
Date: Sun, 24 Feb 2019 05:04:05 +0000
Message-ID: <56227.rc259603740@nixpkgs.nixlore.dev>
In-Reply-To: <56227.patch.a043d6af4406@nixpkgs.nixlore.dev>
References: <56227@nixpkgs.nixlore.dev> <56227.patch.a043d6af4406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56227#discussion_r259603740
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/config.nix b/pkgs/top-level/config.nix
> @@ -0,0 +1,204 @@
> [...]
> +          withGtk = false;
> +          gtkSupport = false;
> +          withGtk2 = false;
> +          gtk2Support = false;
> +          withGtk3 = false;
> +          gtk3Support = false;
> +          gtk2 = null;
> +          gtk3 = null;

I think we should change nixpkgs to use a single variant throughout, but this could be done in a future PR.
