From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant-custom-components.spook: 5.12.0 -> 6.1.0
Date: Mon, 21 Dec 2026 23:11:06 +0000
Message-ID: <605311.rc5009260909@nixpkgs.nixlore.dev>
In-Reply-To: <605311.rc5008352615@nixpkgs.nixlore.dev>
References: <605311@nixpkgs.nixlore.dev> <605311.rc5008352615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605311#discussion_r5009260909
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/home-assistant/custom-components/spook/package.nix b/pkgs/servers/home-assistant/custom-components/spook/package.nix
> @@ -32,57 +34,51 @@ buildHomeAssistantComponent (finalAttrs: {
>  
>    dependencies = [
>      cronsim
> +    skia-pathops
>    ];
>  
> +  postInstall = ''

I could not test this yet, but the files should now be generated in the correct place and be installed.
