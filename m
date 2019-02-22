From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shab: init at 1.0.0
Date: Fri, 22 Feb 2019 11:09:59 +0000
Message-ID: <56164.rc259300603@nixpkgs.nixlore.dev>
In-Reply-To: <56164.rc259247124@nixpkgs.nixlore.dev>
References: <56164@nixpkgs.nixlore.dev> <56164.rc259247124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56164#discussion_r259300603
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/shab/default.nix b/pkgs/tools/text/shab/default.nix
> @@ -0,0 +1,2 @@
> +{ pkgs ? import <nixpkgs> {}, ... }:
> +pkgs.callPackage ./shab.nix {}

I copied most of the nix code from upstream and went too fast :)
