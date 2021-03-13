From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitqlient: init at 1.1.0
Date: Sat, 13 Mar 2021 11:25:08 +0000
Message-ID: <86706.rc593738893@nixpkgs.nixlore.dev>
In-Reply-To: <86706.rc419525441@nixpkgs.nixlore.dev>
References: <86706@nixpkgs.nixlore.dev> <86706.rc419525441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86706#discussion_r593738893
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitqlient/default.nix b/pkgs/applications/version-management/gitqlient/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    repo = "GitQlient";
> +    rev = "v${version}";
> +    sha256 = "1x3i2w2xdvq7fknrpdcqsmf8bp9s9w8hyw2f3c3fvpyrhmm5ck28";
> +    fetchSubmodules = true;
> +  };
> +
> +  buildInputs = [ qtbase ];
> +  nativeBuildInputs = [ qmake ];

As of 1.3.0, qtwebengine is required.
