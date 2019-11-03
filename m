From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paperwork: add missing dependency
Date: Sun, 03 Nov 2019 19:50:12 +0000
Message-ID: <72640.rc341868870@nixpkgs.nixlore.dev>
In-Reply-To: <72640.rc341867087@nixpkgs.nixlore.dev>
References: <72640@nixpkgs.nixlore.dev> <72640.rc341867087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72640#discussion_r341868870
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperwork/default.nix b/pkgs/applications/office/paperwork/default.nix
> @@ -1,6 +1,6 @@
>  { lib, python3Packages, gtk3, cairo
>  , aspellDicts, buildEnv
> -, gnome3, librsvg
> +, gnome3, librsvg, pandas

oh yea, been writing too many python modules xD
