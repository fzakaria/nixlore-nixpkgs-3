From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Checked maintainers
Date: Sat, 14 Mar 2020 13:09:58 +0000
Message-ID: <82461.rc392587306@nixpkgs.nixlore.dev>
In-Reply-To: <82461.rc392565409@nixpkgs.nixlore.dev>
References: <82461@nixpkgs.nixlore.dev> <82461.rc392565409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82461#discussion_r392587306
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -3135,7 +3251,7 @@
>    infinisil = {
>      email = "contact@infinisil.com";
>      github = "infinisil";
> -    githubId = 20525370;
> +    #githubId = 20525370;

This was a test to see whether ofborg would catch it (seems to have worked, but it's not very nice (also impure), so I'll change this)
