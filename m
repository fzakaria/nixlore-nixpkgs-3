From: "dadada" <dadada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] managesieve: init at 0.6
Date: Sun, 13 Oct 2019 08:20:31 +0000
Message-ID: <71028.rc334267890@nixpkgs.nixlore.dev>
In-Reply-To: <71028.rc334263052@nixpkgs.nixlore.dev>
References: <71028@nixpkgs.nixlore.dev> <71028.rc334263052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71028#discussion_r334267890
X-GitHub-Login: dadada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -25148,4 +25148,6 @@ in
>  
>    keycard-cli = callPackage ../tools/security/keycard-cli {};
>  
> +  managesieve = python3Packages.callPackage ../development/python-modules/managesieve {};

Thanks for the helpful advice
