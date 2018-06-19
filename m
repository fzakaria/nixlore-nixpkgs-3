From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-update-source: 0.5.0 -> 0.6.3
Date: Tue, 19 Jun 2018 13:04:00 +0000
Message-ID: <42220.rc196413901@nixpkgs.nixlore.dev>
In-Reply-To: <42220.patch.e905a3a417ba@nixpkgs.nixlore.dev>
References: <42220@nixpkgs.nixlore.dev> <42220.patch.e905a3a417ba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42220#discussion_r196413901
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-update-source/default.nix b/pkgs/tools/package-management/nix-update-source/default.nix
> @@ -1,12 +1,12 @@
> [...]
> +  version = "0.6.3";
>    name = "nix-update-source-${version}";
>    src = fetchFromGitHub {
>      owner = "timbertson";
>      repo = "nix-update-source";
> -    rev = "version-0.5.0";
> -    sha256 = "13icwk249frddsmn9albasikwp8asmgvp3jf9xj9adzh63wzh1i7";
> +    rev = "version-0.6.3";

Can you make this a variable? `rev = "version-${version}";`?
