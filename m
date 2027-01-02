From: "weriomat" <weriomat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unpoller: modernize
Date: Sat, 02 Jan 2027 00:09:55 +0000
Message-ID: <610360.rc5119656391@nixpkgs.nixlore.dev>
In-Reply-To: <610360.rc5119611280@nixpkgs.nixlore.dev>
References: <610360@nixpkgs.nixlore.dev> <610360.rc5119611280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610360#discussion_r5119656391
X-GitHub-Login: weriomat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/un/unpoller/package.nix b/pkgs/by-name/un/unpoller/package.nix
> @@ -8,29 +8,39 @@
> [...]
>  
>    vendorHash = "sha256-9B6Lhi7jWn5u2Iig3c49ky8kYaNlFiefIVwYdnOEsIo=";
>  
>    ldflags = [
> -    "-w"
>      "-s"
> -    "-X golift.io/version.Version=${finalAttrs.version}"
> +    "-w"

Oh didn't know that, good catch.
Thanks!
