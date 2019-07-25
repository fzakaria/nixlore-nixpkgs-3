From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyperkit: init at 0.20190201
Date: Thu, 25 Jul 2019 15:22:53 +0000
Message-ID: <65357.rc307356871@nixpkgs.nixlore.dev>
In-Reply-To: <65357.patch.a97f9fa034cb@nixpkgs.nixlore.dev>
References: <65357@nixpkgs.nixlore.dev> <65357.patch.a97f9fa034cb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65357#discussion_r307356871
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/hyperkit/default.nix b/pkgs/applications/virtualization/hyperkit/default.nix
> @@ -0,0 +1,51 @@
> +{ stdenv, lib, fetchFromGitHub
> +, Hypervisor, vmnet, SystemConfiguration
> +, xpc, libobjc, dtrace
> +}:
> +
> +let
> +  # Make sure to keep those in sync

These are not in sync. Tag ```v0.20190201``` referes to ```64bbfbec66900334d91bb2ac32de60b5187cf6c9```.

Question, why not only using the tag itself?
