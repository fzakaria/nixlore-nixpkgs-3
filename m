From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bs-platform: don't build a development binary
Date: Wed, 22 Jan 2020 01:09:02 +0000
Message-ID: <77726.rc369326145@nixpkgs.nixlore.dev>
In-Reply-To: <77726.rc366734650@nixpkgs.nixlore.dev>
References: <77726@nixpkgs.nixlore.dev> <77726.rc366734650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77726#discussion_r369326145
X-GitHub-Login: anmonteiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bs-platform/default.nix b/pkgs/development/compilers/bs-platform/default.nix
> @@ -23,6 +23,6 @@ in
>      platforms = platforms.all;
>      # Currently there is an issue with aarch build in hydra
>      # https://github.com/BuckleScript/bucklescript/issues/4091
> -    badPlatforms = platforms.aarch64;
> +    # badPlatforms = platforms.aarch64;

Hey @bobzhang, logs here: https://logs.nix.ci/?key=nixos/nixpkgs.77726&attempt_id=25497bfb-33dc-4721-aae3-2c7d3c755f93
