From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gitlab: 12.3.5 -> 12.4.0 + module fixes
Date: Mon, 28 Oct 2019 12:22:38 +0000
Message-ID: <72088.rc339533798@nixpkgs.nixlore.dev>
In-Reply-To: <72088.rc339526822@nixpkgs.nixlore.dev>
References: <72088@nixpkgs.nixlore.dev> <72088.rc339526822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72088#discussion_r339533798
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitlab/gitlab-shell/deps.nix b/pkgs/applications/version-management/gitlab/gitlab-shell/deps.nix
> @@ -68,10 +113,37 @@
>      fetch = {
>        type = "git";
>        url = "https://github.com/getsentry/raven-go";
> -      rev = "v0.1.0";
> +      rev = "v0.1.2";
>        sha256 = "1dl80kar4lzdcfl3w6jssi1ld6bv0rmx6sp6bz6rzysfr9ilm02z";

Indeed, that's weird. I guess it worked for me since the old package was already in my store. I know I ran `nix-collect-garbage`, but I might have had a `result` lying around somewhere...
