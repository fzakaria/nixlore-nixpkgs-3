From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] music-assistant: 2.10.6 -> 2.11.1
Date: Wed, 23 Dec 2026 19:52:16 +0000
Message-ID: <606534.rc5037840871@nixpkgs.nixlore.dev>
In-Reply-To: <606534.rc5036179081@nixpkgs.nixlore.dev>
References: <606534@nixpkgs.nixlore.dev> <606534.rc5036179081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606534#discussion_r5037840871
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mu/music-assistant/frontend.nix b/pkgs/by-name/mu/music-assistant/frontend.nix
> @@ -1,20 +1,19 @@
> [...]
> +  version = "2.17.405.post1";
>    pyproject = true;
>  
> -  src = fetchPypi {
> -    pname = "music_assistant_frontend";
> -    inherit version;
> -    hash = "sha256-52iGo3vB23xz9oMSRgkAgPHIeiGzrWHYDbnTiyAYuzU=";
> +  src = fetchurl {

They switched to another release model which was kinda annoying to deal with.
