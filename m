From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added fetchRepoProject
Date: Fri, 24 Mar 2017 03:16:21 +0000
Message-ID: <24239.rc107828319@nixpkgs.nixlore.dev>
In-Reply-To: <24239@nixpkgs.nixlore.dev>
References: <24239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24239#discussion_r107828319
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchrepoproject/test.nix b/pkgs/build-support/fetchrepoproject/test.nix
> @@ -0,0 +1,12 @@
> +with import <nixpkgs> {};
> +let fetcher = import ./default.nix {inherit stdenv cacert
> +git gitRepo gnupg;};
> +in

Same formatting issues here, sorry 😄
