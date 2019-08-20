From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Tue, 20 Aug 2019 17:22:41 +0000
Message-ID: <65480.rc315810374@nixpkgs.nixlore.dev>
In-Reply-To: <65480.rc315799884@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.rc315799884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r315810374
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +
> +mkDerivation rec {
> +  version = "0.9.1";
> +  pname = "syncthingtray";
> +
> +  src = fetchFromGitHub {
> +    owner  = "Martchus";
> +    repo   = pname;

TBH, your arguments make sense and I don't care much. I just copied these from other expressions so I'll do as you wish.
