From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrgb: init at unstable-2020-03-03
Date: Tue, 10 Mar 2020 18:31:58 +0000
Message-ID: <82269.rc390526590@nixpkgs.nixlore.dev>
In-Reply-To: <82269.patch.8f164717229b@nixpkgs.nixlore.dev>
References: <82269@nixpkgs.nixlore.dev> <82269.patch.8f164717229b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82269#discussion_r390526590
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openrgb/default.nix b/pkgs/applications/misc/openrgb/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +}:
> +stdenv.mkDerivation rec {
> +  pname = "openrgb";
> +  version = "unstable-${date}";
> +
> +  date = "2020-03-03";
> +
> +  src = fetchFromGitHub {

I used GitHub because we need submodules, and the source seems to be equivalent with what's available on GitLab
