From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gvisor: init at 2019-11-14
Date: Thu, 28 Nov 2019 16:07:04 +0000
Message-ID: <73097.rc351858274@nixpkgs.nixlore.dev>
In-Reply-To: <73097.patch.3147b0a09ec9@nixpkgs.nixlore.dev>
References: <73097@nixpkgs.nixlore.dev> <73097.patch.3147b0a09ec9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73097#discussion_r351858274
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/gvisor/default.nix b/pkgs/applications/virtualization/gvisor/default.nix
> @@ -0,0 +1,107 @@
> +{ stdenv
> +, buildBazelPackage
> +, fetchFromGitHub
> +, cacert
> +

can you remove that stray newline?
