From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] m32edit and x32edit: init at 3.2
Date: Sun, 20 May 2018 00:10:10 +0000
Message-ID: <40666.rc189447811@nixpkgs.nixlore.dev>
In-Reply-To: <40666.rc188977122@nixpkgs.nixlore.dev>
References: <40666@nixpkgs.nixlore.dev> <40666.rc188977122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40666#discussion_r189447811
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/M32edit/default.nix b/pkgs/applications/audio/M32edit/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  version = "3.2";
> +
> +  src = fetchurl {
> +    url = "http://downloads.music-group.com/software/behringer/M32/M32-Edit_LINUX_64bit_${version}.tar.gz";
> +    sha256 = "1cds6qinz37086l6pmmgrzrxadygjr2z96sjjyznnai2wz4z2nrd";
> +  };
> +
> +  sourceRoot = ".";

It doesn't build without this.
