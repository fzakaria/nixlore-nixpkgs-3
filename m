From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linphone: 3.12.0 -> unstable-2020-03-06
Date: Fri, 27 Mar 2020 09:27:40 +0000
Message-ID: <82939.rc399134163@nixpkgs.nixlore.dev>
In-Reply-To: <82939.patch.1e9f7710554f@nixpkgs.nixlore.dev>
References: <82939@nixpkgs.nixlore.dev> <82939.patch.1e9f7710554f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82939#discussion_r399134163
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ortp/default.nix b/pkgs/development/libraries/ortp/default.nix
> @@ -1,25 +1,29 @@
> [...]
> +  version = "unstable-2020-03-17";
>  
> -  src = fetchFromGitHub {
> -    owner = "BelledonneCommunications";
> -    repo = pname;
> -    rev = version;
> -    sha256 = "12cwv593bsdnxs0zfcp07vwyk7ghlz2wv7vdbs1ksv293w3vj2rv";
> +  src = fetchurl {

use fetchFromGitLab
