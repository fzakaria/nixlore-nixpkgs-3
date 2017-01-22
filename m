From: "joncojonathan" <joncojonathan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Updated_versions_of_various_Jetbrains_applicati?= =?utf-8?q?ons,_including_PHPStor=E2=80=A6?=
Date: Sun, 22 Jan 2017 15:51:26 +0000
Message-ID: <22030.rc97226206@nixpkgs.nixlore.dev>
In-Reply-To: <22030.rc97225357@nixpkgs.nixlore.dev>
References: <22030@nixpkgs.nixlore.dev> <22030.rc97225357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22030#discussion_r97226206
X-GitHub-Login: joncojonathan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/idea/default.nix b/pkgs/applications/editors/idea/default.nix
> @@ -340,12 +340,12 @@ in
>  
>    datagrip = buildDataGrip rec {
>      name = "datagrip-${version}";
> -    version = "2016.3.2";
> +    version = "2016.3";

@globin @Mic92 I've updated the commit message and corrected the datagrip version.  I've also corrected the hash for it as that seems to have regressed.

I've tested datagrip too.
