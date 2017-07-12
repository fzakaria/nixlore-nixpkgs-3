From: "afrepues" <afrepues@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] gitlab: 8.17.6 -> 9.4.5
Date: Wed, 12 Jul 2017 21:02:19 +0000
Message-ID: <27159.rc127071097@nixpkgs.nixlore.dev>
In-Reply-To: <27159.patch.8975d153a0d4@nixpkgs.nixlore.dev>
References: <27159@nixpkgs.nixlore.dev> <27159.patch.8975d153a0d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27159#discussion_r127071097
X-GitHub-Login: afrepues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab-workhorse/default.nix b/pkgs/applications/version-management/gitlab-workhorse/default.nix
> @@ -1,14 +1,14 @@
>  { stdenv, fetchFromGitLab, git, go }:
>  
>  stdenv.mkDerivation rec {
> -  version = "1.3.0";
> +  version = "2.2.0";

The `GITLAB_WORKHORSE_VERSION` says this should be 2.1.1, why use 2.2 instead?
