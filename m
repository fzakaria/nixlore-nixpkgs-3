From: "toon23" <toon23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Profanity 0.7.0
Date: Tue, 06 Aug 2019 20:31:47 +0000
Message-ID: <66119.rc311260955@nixpkgs.nixlore.dev>
In-Reply-To: <66119.rc311125980@nixpkgs.nixlore.dev>
References: <66119@nixpkgs.nixlore.dev> <66119.rc311125980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66119#discussion_r311260955
X-GitHub-Login: toon23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/profanity/default.nix b/pkgs/applications/networking/instant-messengers/profanity/default.nix
> @@ -8,25 +8,27 @@
> [...]
>  stdenv.mkDerivation rec {
>    name = "profanity-${version}";
> -  version = "0.6.0";
> +  version = "0.7.0";
>  
>    src = fetchFromGitHub {
> -    owner = "boothj5";
> +    owner = "profanity-im";

I've just noticed that the link https://github.com/boothj5/profanity redirects to https://github.com/profanity-im/profanity, so I'm assumed that it's better to use this. I'm a new user of profanity since it has OMEMO-support, and I cannot find an official resource announcing that change. If the redirect is not enough to trust this change I will ask on mailing list for a official statement.
