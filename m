From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonota: init at 2018-10-07
Date: Sun, 03 Feb 2019 05:20:55 +0000
Message-ID: <50257.rc253287893@nixpkgs.nixlore.dev>
In-Reply-To: <50257.rc232893896@nixpkgs.nixlore.dev>
References: <50257@nixpkgs.nixlore.dev> <50257.rc232893896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50257#discussion_r253287893
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/sonota/default.nix b/pkgs/tools/misc/sonota/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +  core = fetchurl {
> +    url    = "https://github.com/xoseperez/espurna/releases/download/${coreVersion}/espurna-${coreVersion}-espurna-core-${coreSize}.bin";
> +    sha256 = coreSha256;
> +  };
> +
> +in buildPythonApplication rec {
> +  name = "sonota-${version}";
> +  version = "20181007";

Done.
