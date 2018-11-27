From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scss_lint: init at 0.57.1
Date: Tue, 27 Nov 2018 21:20:43 +0000
Message-ID: <51103.rc236850611@nixpkgs.nixlore.dev>
In-Reply-To: <51103.rc236734885@nixpkgs.nixlore.dev>
References: <51103@nixpkgs.nixlore.dev> <51103.rc236734885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51103#discussion_r236850611
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/scss_lint/default.nix b/pkgs/development/tools/scss_lint/default.nix
> @@ -0,0 +1,15 @@
> +{ lib, bundlerApp }:
> +
> +bundlerApp {
> +  pname = "scss_lint";

:+1: I'll update.
