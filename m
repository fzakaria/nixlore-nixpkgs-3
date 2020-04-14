From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dgedit: init at 0.10.0
Date: Tue, 14 Apr 2020 12:56:11 +0000
Message-ID: <83597.rc408113769@nixpkgs.nixlore.dev>
In-Reply-To: <83597.rc401116419@nixpkgs.nixlore.dev>
References: <83597@nixpkgs.nixlore.dev> <83597.rc401116419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83597#discussion_r408113769
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/dgedit/default.nix b/pkgs/applications/audio/dgedit/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    fetchSubmodules = true;
> +  };
> +
> +  nativeBuildInputs = [ pkg-config autoreconfHook ];
> +  buildInputs = [ qt4 libao libsndfile ];
> +
> +  meta = with stdenv.lib; {
> +    description = "the DrumGizmo drumkit editor";

Did you keep the small `the` on purpose?
