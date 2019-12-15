From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pick-colour-picker: init at unstable-2019-10-11
Date: Sun, 15 Dec 2019 13:36:46 +0000
Message-ID: <74562.rc357979445@nixpkgs.nixlore.dev>
In-Reply-To: <74562.patch.6036e924443b@nixpkgs.nixlore.dev>
References: <74562@nixpkgs.nixlore.dev> <74562.patch.6036e924443b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74562#discussion_r357979445
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -24962,6 +24962,10 @@ in
>  
>    rfc-bibtex = python3Packages.callPackage ../development/python-modules/rfc-bibtex { };
>  
> +  pick-colour-picker = python3Packages.callPackage ../development/python-modules/pick-colour-picker {

Programs generally should not be in `python-modules` but rather the most appropriate directory based on the category of the software.
