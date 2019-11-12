From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-policy-agent: init at 0.15.0
Date: Tue, 12 Nov 2019 19:38:40 +0000
Message-ID: <73043.rc345405536@nixpkgs.nixlore.dev>
In-Reply-To: <73043.rc344336181@nixpkgs.nixlore.dev>
References: <73043@nixpkgs.nixlore.dev> <73043.rc344336181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73043#discussion_r345405536
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/open-policy-agent/default.nix b/pkgs/development/tools/open-policy-agent/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildGoPackage, fetchFromGitHub }:
> +
> +buildGoPackage rec {
> +  pname = "open-policy-agent";
> +  version = "v0.9.2";

Oops, I know it moreover :/
