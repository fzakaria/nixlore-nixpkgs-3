From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scrcpy: 1.3 -> 1.5
Date: Fri, 07 Dec 2018 02:18:18 +0000
Message-ID: <51427.rc239678450@nixpkgs.nixlore.dev>
In-Reply-To: <51427.patch.82f9faa68397@nixpkgs.nixlore.dev>
References: <51427@nixpkgs.nixlore.dev> <51427.patch.82f9faa68397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51427#discussion_r239678450
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/scrcpy/default.nix b/pkgs/misc/scrcpy/default.nix
> @@ -22,9 +22,22 @@ stdenv.mkDerivation rec {
>      owner = "Genymobile";
>      repo = "scrcpy";
>      rev = "v${version}";

I think we need to use the `fixversion` tag here also.
