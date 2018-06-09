From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tiscamera: Init at 0.9.1
Date: Sat, 09 Jun 2018 17:39:22 +0000
Message-ID: <41738.rc194234597@nixpkgs.nixlore.dev>
In-Reply-To: <41738.patch.d29095fa5056@nixpkgs.nixlore.dev>
References: <41738@nixpkgs.nixlore.dev> <41738.patch.d29095fa5056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41738#discussion_r194234597
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/tiscamera/default.nix b/pkgs/os-specific/linux/tiscamera/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  pname = "tiscamera";
> +  version = "0.9.1";
> +  name = "${pname}-${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "TheImagingSource";
> +    repo = "${pname}";
> +    rev = "v-${pname}-${version}";

rev = "v-${name}";
