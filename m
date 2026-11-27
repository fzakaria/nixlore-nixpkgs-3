From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.{hassette,hassette-client,hassette-wire}: init at 0.70.0
Date: Fri, 27 Nov 2026 13:43:23 +0000
Message-ID: <582923.rc4720110978@nixpkgs.nixlore.dev>
In-Reply-To: <582923.patch.1b9e2e2d65f4@nixpkgs.nixlore.dev>
References: <582923@nixpkgs.nixlore.dev> <582923.patch.1b9e2e2d65f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582923#discussion_r4720110978
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127134323.vXpCK6aFxxFCYUP-JjLM0gq0NzYXNnxIPqy9nqPxelE@z>

> diff --git a/pkgs/servers/home-assistant/custom-components/hassette/package.nix b/pkgs/servers/home-assistant/custom-components/hassette/package.nix
> @@ -0,0 +1,40 @@
> +{
> +  lib,
> +  buildHomeAssistantComponent,
> +  fetchFromGitHub,
> +  hassette-client,
> +}:
> +
> +buildHomeAssistantComponent rec {

```suggestion
buildHomeAssistantComponent (finalAttrs: {
```
