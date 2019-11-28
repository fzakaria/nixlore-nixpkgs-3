From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] akira-unstable: init at 2019-10-12
Date: Thu, 28 Nov 2019 16:05:27 +0000
Message-ID: <74332.rc351857558@nixpkgs.nixlore.dev>
In-Reply-To: <74332.rc351844017@nixpkgs.nixlore.dev>
References: <74332@nixpkgs.nixlore.dev> <74332.rc351844017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74332#discussion_r351857558
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/akira/default.nix b/pkgs/applications/graphics/akira/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "akiraux";
> +    repo = "Akira";
> +    rev = "cab952dee4591b6bde34d670c1f853f5a3ff6b19";
> +    sha256 = "1fp3a79hkh6xwwqqdrx4zqq2zhsm236c6fhhl5f2nmi108yxz04q";
> +  };
> +
> +  nativeBuildInputs = [ desktop-file-utils meson ninja pkgconfig vala_0_40 wrapGAppsHook ];

there's also https://github.com/akiraux/Akira/commit/bcda8fd53f6f232db0b6411269ba108af551629f.patch, this one is actually committed so maybe it's better. (not sure if it applies though).
