From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deno: init at 1.0.0
Date: Thu, 14 May 2020 07:30:01 +0000
Message-ID: <87653.rc424926161@nixpkgs.nixlore.dev>
In-Reply-To: <87653.rc424909702@nixpkgs.nixlore.dev>
References: <87653@nixpkgs.nixlore.dev> <87653.rc424909702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87653#discussion_r424926161
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
> @@ -0,0 +1,106 @@
> +{ stdenv, fetchurl, fetchFromGitHub, rust, rustPlatform, python27, installShellFiles }:

I've ran `nixpkgs-fmt` but it didn't move them automatically. I've manually moved them & after a rerun they're still on their separate lines
