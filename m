From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclipse-plugin-vrapper: init at 0.72.0
Date: Tue, 03 Oct 2017 10:02:38 +0000
Message-ID: <29948.rc142359997@nixpkgs.nixlore.dev>
In-Reply-To: <29948.rc142003687@nixpkgs.nixlore.dev>
References: <29948@nixpkgs.nixlore.dev> <29948.rc142003687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29948#discussion_r142359997
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/eclipse/plugins.nix b/pkgs/applications/editors/eclipse/plugins.nix
> @@ -447,6 +447,27 @@ rec {
> [...]
> +  vrapper = buildEclipseUpdateSite rec {
> +    name = "vrapper-${version}";
> +    version = "0.72.0";
> +    owner = "vrapper";
> +    repo = "vrapper";
> +    date = "20170311";
> +
> +    src = fetchzip {

Wow that's super interesting, thank you both for your detailed answers!
