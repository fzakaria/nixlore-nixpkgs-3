From: "curiousleo" <curiousleo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lorri: unstable-2020-01-09 -> 1.0
Date: Tue, 04 Feb 2020 16:46:58 +0000
Message-ID: <79230.rc374790965@nixpkgs.nixlore.dev>
In-Reply-To: <79230.patch.b3c3107068f7@nixpkgs.nixlore.dev>
References: <79230@nixpkgs.nixlore.dev> <79230.patch.b3c3107068f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79230#discussion_r374790965
X-GitHub-Login: curiousleo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lorri/default.nix b/pkgs/tools/misc/lorri/default.nix
> @@ -27,11 +27,11 @@ rustPlatform.buildRustPackage rec {
>      owner = "target";
>      repo = pname;
>      # Run `eval $(nix-build -A lorri.updater)` after updating the revision!

Done.
