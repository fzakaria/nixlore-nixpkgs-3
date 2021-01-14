From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgedit: init at 0.10.0
Date: Thu, 14 Jan 2021 17:27:23 +0000
Message-ID: <83597.rc557566576@nixpkgs.nixlore.dev>
In-Reply-To: <83597.patch.edd795ce6f0c@nixpkgs.nixlore.dev>
References: <83597@nixpkgs.nixlore.dev> <83597.patch.edd795ce6f0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83597#discussion_r557566576
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/dgedit/default.nix b/pkgs/applications/audio/dgedit/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ pkg-config autoreconfHook wrapQtAppsHook ];
> +  buildInputs = [ qtbase qtx11extras qttools libao libsndfile ];
> +
> +  meta = with lib; {
> +    description = "the DrumGizmo drumkit editor";

Please capitalize "the" or remove it.
