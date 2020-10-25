From: "flyfloh" <flyfloh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] forked-daapd: init at 27.2
Date: Sun, 25 Oct 2020 14:51:08 +0000
Message-ID: <85550.rc511606898@nixpkgs.nixlore.dev>
In-Reply-To: <85550.rc502773240@nixpkgs.nixlore.dev>
References: <85550@nixpkgs.nixlore.dev> <85550.rc502773240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85550#discussion_r511606898
X-GitHub-Login: flyfloh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/forked-daapd/default.nix b/pkgs/servers/forked-daapd/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  spotifySupport ? false, libspotify ? null
> +}:
> +
> +let
> +  version = "27.2";
> +  name = "forked-daapd";
> +in stdenv.mkDerivation {
> +  inherit name;

Thanks. That works.
