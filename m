From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uefi-firmware-parser: init at 1.8
Date: Tue, 28 May 2019 14:02:13 +0000
Message-ID: <62100.rc288120848@nixpkgs.nixlore.dev>
In-Reply-To: <62100.patch.8c70461b5549@nixpkgs.nixlore.dev>
References: <62100@nixpkgs.nixlore.dev> <62100.patch.8c70461b5549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62100#discussion_r288120848
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/analysis/uefi-firmware-parser/default.nix b/pkgs/development/tools/analysis/uefi-firmware-parser/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  pname = "uefi-firmware-parser";
> +  version = "1.8";
> +
> +  # Version 1.8 is not published on pypi
> +  src = fetchFromGitHub {
> +    owner = "theopolis";
> +    repo = "uefi-firmware-parser";
> +    rev = "044fbde61970eaa626852b5b70821822c612c9f0";

There is a `v1.8` tag on the GH repo
