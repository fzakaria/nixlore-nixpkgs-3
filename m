From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zenmonitor: init at 1.3
Date: Mon, 27 Jan 2020 23:38:13 +0000
Message-ID: <73815.rc371543095@nixpkgs.nixlore.dev>
In-Reply-To: <73815.patch.fb775ae4723f@nixpkgs.nixlore.dev>
References: <73815@nixpkgs.nixlore.dev> <73815.patch.fb775ae4723f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73815#discussion_r371543095
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/zenmonitor/default.nix b/pkgs/os-specific/linux/zenmonitor/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchFromGitHub, pkgconfig, gtk3, wrapGAppsHook }:
> +
> +stdenv.mkDerivation rec {
> +  name = "zenmonitor";
> +  version = "1.2";

it looks like 1.3 was released a few days ago, would you mind updating it? https://github.com/ocerman/zenmonitor/releases/tag/v1.3
