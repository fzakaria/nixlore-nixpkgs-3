From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cloud-sdk: fix gsutil startup crash
Date: Thu, 13 Feb 2020 13:13:08 +0000
Message-ID: <80010.rc378850585@nixpkgs.nixlore.dev>
In-Reply-To: <80010.patch.5bda7e7fb265@nixpkgs.nixlore.dev>
References: <80010@nixpkgs.nixlore.dev> <80010.patch.5bda7e7fb265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80010#discussion_r378850585
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/google-cloud-sdk/default.nix b/pkgs/tools/admin/google-cloud-sdk/default.nix
> @@ -42,6 +42,7 @@ in stdenv.mkDerivation rec {
>  
>    patches = [
>      ./gcloud-path.patch
> +    ./gsutil-disable-updates.patch

That file is missing in the PR.
