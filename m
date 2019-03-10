From: "bkchr" <bkchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: Fixes build with rust 1.33
Date: Sun, 10 Mar 2019 17:14:09 +0000
Message-ID: <57175.rc264048806@nixpkgs.nixlore.dev>
In-Reply-To: <57175.rc264047156@nixpkgs.nixlore.dev>
References: <57175@nixpkgs.nixlore.dev> <57175.rc264047156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57175#discussion_r264048806
X-GitHub-Login: bkchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox/common.nix b/pkgs/applications/networking/browsers/firefox/common.nix
> @@ -92,6 +92,15 @@ let
>  
>    browserPatches = [
>      ./env_var_for_system_dir.patch
> +    (fetchpatch {

Is there already an example for doing this?
