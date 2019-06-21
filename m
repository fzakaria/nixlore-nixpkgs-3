From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] conftest: init at 0.7.0
Date: Fri, 21 Jun 2019 21:02:40 +0000
Message-ID: <63610.rc296393548@nixpkgs.nixlore.dev>
In-Reply-To: <63610.rc296345382@nixpkgs.nixlore.dev>
References: <63610@nixpkgs.nixlore.dev> <63610.rc296345382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63610#discussion_r296393548
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/conftest/default.nix b/pkgs/development/tools/conftest/default.nix
> @@ -0,0 +1,34 @@
> +{ lib, buildGoModule, fetchFromGitHub }:
> +
> +let version = "0.7.0"; in
> +
> +buildGoModule {
> +  pname = "helmfile";

wow, thanks!
