From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vnote: init at 2.5
Date: Fri, 24 May 2019 11:29:44 +0000
Message-ID: <61979.rc287321290@nixpkgs.nixlore.dev>
In-Reply-To: <61979.patch.07cac4f9bec7@nixpkgs.nixlore.dev>
References: <61979@nixpkgs.nixlore.dev> <61979.patch.07cac4f9bec7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61979#discussion_r287321290
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/vnote/default.nix b/pkgs/applications/office/vnote/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  version = "2.5";
> +  name = "vnote-v${version}";
> +
> +  src = fetchFromGitHub {
> +    owner = "tamlok";
> +    repo = "vnote";
> +    fetchSubmodules = true;
> +    rev = "8d780bd5898464139e252623ffaccd966e093ff1";

rev = "v${version}";
