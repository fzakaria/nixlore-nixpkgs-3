From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deadbeef: 1.8.0 -> 1.8.2
Date: Fri, 28 Feb 2020 07:54:29 +0000
Message-ID: <81010.rc385551794@nixpkgs.nixlore.dev>
In-Reply-To: <81010.patch.462199ff4149@nixpkgs.nixlore.dev>
References: <81010@nixpkgs.nixlore.dev> <81010.patch.462199ff4149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81010#discussion_r385551794
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/deadbeef/default.nix b/pkgs/applications/audio/deadbeef/default.nix
> @@ -59,21 +59,21 @@ assert remoteSupport -> curl != null;
> [...]
>      repo = "deadbeef";
>      rev = version;
> -    sha256 = "126i5qlkpv7pvi1mmc9y0jhqs6jjspsj7j615n2ddvsb2jsps81c";
> +    sha256 = "016wwnh5jqdcfxn1ff6in5dz73c3gdhh3fva8inq7sc3vzdz5khj";
>    };
>  
> -  patches = [
> +  #patches = [

Could you remove these lines instead of commenting them?
