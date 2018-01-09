From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] Add papis: 0.5.0
Date: Tue, 09 Jan 2018 10:07:30 +0000
Message-ID: <32760.rc160363983@nixpkgs.nixlore.dev>
In-Reply-To: <32760.rc157376718@nixpkgs.nixlore.dev>
References: <32760@nixpkgs.nixlore.dev> <32760.rc157376718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32760#discussion_r160363983
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6252,6 +6254,10 @@ in {
>  
>    paperwork-backend = callPackage ../applications/office/paperwork/backend.nix { };
>  
> +  papis = callPackage ../applications/office/papis { };

Moved to `all-packages.nix`.
