From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] service-wrapper: init at 16.04.0
Date: Tue, 03 Jan 2017 23:03:50 +0000
Message-ID: <20423.rc94502700@nixpkgs.nixlore.dev>
In-Reply-To: <20423.patch.18188947fa36@nixpkgs.nixlore.dev>
References: <20423@nixpkgs.nixlore.dev> <20423.patch.18188947fa36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20423#discussion_r94502700
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/service-wrapper/default.nix b/pkgs/os-specific/linux/service-wrapper/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +let
> +  name = "service-wrapper-${version}";
> +  version = "16.04.0"; # Ajar to Ubuntu Release
> +in
> +runCommand "${name}" {
> +  script = substituteAll {
> +    src = ./service-wrapper.sh;

Is there an URL, where this could be downloaded from?
