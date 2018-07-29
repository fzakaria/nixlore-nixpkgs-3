From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] parity: 1.10.8 -> 1.11.8; parity-beta: init at 2.0.1
Date: Sun, 29 Jul 2018 11:28:59 +0000
Message-ID: <44170.rc205969998@nixpkgs.nixlore.dev>
In-Reply-To: <44170.patch.f8747a4bb378@nixpkgs.nixlore.dev>
References: <44170@nixpkgs.nixlore.dev> <44170.patch.f8747a4bb378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44170#discussion_r205969998
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/altcoins/default.nix b/pkgs/applications/altcoins/default.nix
> @@ -86,6 +86,7 @@ rec {
>    };
>  
>    parity = callPackage ./parity { };
> +  parity-beta = callPackage ./parity/beta.nix { };

Do you intend to keep this package up to date? I ask because nightly builds that we had in nixpkgs tend to bitrot.
