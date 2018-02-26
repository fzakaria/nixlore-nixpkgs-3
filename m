From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 2.10.82 -> 2.12.8
Date: Mon, 26 Feb 2018 23:48:15 +0000
Message-ID: <35557.rc170774434@nixpkgs.nixlore.dev>
In-Reply-To: <35557.patch.7c680e1f3940@nixpkgs.nixlore.dev>
References: <35557@nixpkgs.nixlore.dev> <35557.patch.7c680e1f3940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35557#discussion_r170774434
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/flexget/default.nix b/pkgs/applications/networking/flexget/default.nix
> @@ -1,80 +1,48 @@
> [...]
> -                                          and not test_double_episodes \
> -                                          and not test_inject_force \
> -                                          and not test_double_prefered \
> -                                          and not test_double \
> -                                          and not test_non_ascii"
> -  '';
> +  # ~400 failures
> +  doCheck = false;

just out of interest: how far did you get? I tried to fix that once, but failed after some time...
