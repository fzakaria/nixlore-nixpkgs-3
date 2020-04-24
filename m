From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musikcube: init at 0.90.1
Date: Fri, 24 Apr 2020 02:28:47 +0000
Message-ID: <84348.rc414246445@nixpkgs.nixlore.dev>
In-Reply-To: <84348.patch.27d8b3ef400b@nixpkgs.nixlore.dev>
References: <84348@nixpkgs.nixlore.dev> <84348.patch.27d8b3ef400b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84348#discussion_r414246445
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/musikcube/default.nix b/pkgs/applications/audio/musikcube/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "clangen";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "1ff2cgbllrl2pl5zfbf0cd9qbf6hqpwr395sa1k245ar4f1rfwpg";
> +  };
> +
> +  patches = [ ./dont-strip.patch ];

Could you add comment adding explanation and linking to the upstream issue?
