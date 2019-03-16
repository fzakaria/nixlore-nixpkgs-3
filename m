From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jcal: init at 0.4.1
Date: Sat, 16 Mar 2019 17:48:11 +0000
Message-ID: <57760.rc266209460@nixpkgs.nixlore.dev>
In-Reply-To: <57760.patch.f7ad3e8aeedc@nixpkgs.nixlore.dev>
References: <57760@nixpkgs.nixlore.dev> <57760.patch.f7ad3e8aeedc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57760#discussion_r266209460
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
> @@ -2648,6 +2648,11 @@
>      github = "limeytexan";
>      name = "Michael Brantley";
>    };
> +  linarcx = {

Consider splitting this out into a separate commit, but keeping it in this PR, since it's needed.
