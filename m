From: "stigtsp" <stigtsp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Feature/gpup
Date: Mon, 06 Jan 2020 10:58:07 +0000
Message-ID: <76917.rc363247534@nixpkgs.nixlore.dev>
In-Reply-To: <76917.patch.53d27aad82bc@nixpkgs.nixlore.dev>
References: <76917@nixpkgs.nixlore.dev> <76917.patch.53d27aad82bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76917#discussion_r363247534
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/gpup/default.nix b/pkgs/development/tools/gpup/default.nix
> @@ -0,0 +1,17 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    inherit rev;
> +    owner = "int128";
> +    repo = "gpup";
> +    sha256 = "0nw9z96x1vk0gm09cz1yy2f870hyn4djb02qhn1f24m58s8mshqj";
> +  };
> +

`meta` section is missing
