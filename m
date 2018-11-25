From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] semver-tool: init at 2.1.0
Date: Sun, 25 Nov 2018 19:08:11 +0000
Message-ID: <51004.rc236085827@nixpkgs.nixlore.dev>
In-Reply-To: <51004.rc236070972@nixpkgs.nixlore.dev>
References: <51004@nixpkgs.nixlore.dev> <51004.rc236070972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51004#discussion_r236085827
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/semver-tool/default.nix b/pkgs/development/tools/misc/semver-tool/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "fsaintjacques";
> +    repo = "semver-tool";
> +    rev = version;
> +    sha256 = "0lpwsa86qb5w6vbnsn892nb3qpxxx9ifxch8pw3ahzx2dqhdgnrr";
> +  };
> +
> +  installPhase = ''

Oh, glad to see that's something we're caring about now :)
