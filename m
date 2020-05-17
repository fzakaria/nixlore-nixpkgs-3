From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd, libfprint : update to 1.90.1
Date: Sun, 17 May 2020 11:55:32 +0000
Message-ID: <75435.rc426252577@nixpkgs.nixlore.dev>
In-Reply-To: <75435.patch.c7c90540dddf@nixpkgs.nixlore.dev>
References: <75435@nixpkgs.nixlore.dev> <75435.patch.c7c90540dddf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75435#discussion_r426252577
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libfprint/default.nix b/pkgs/development/libraries/libfprint/default.nix
> @@ -1,41 +1,30 @@
> [...]
> +  pname = "libfprint";
> +  version = "1.90.1";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.freedesktop.org";
> +    owner = "libfprint";
> +    repo = "libfprint";
> +    rev = "66c9e4a829a06a25d8b6160cdfbad1d47ef5b81a";

similarly, this should be a tag, or the version should be `unstable-yyyy-mm-dd`
