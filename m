From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] infamousPlugins: init at 0.2.03
Date: Fri, 02 Feb 2018 18:36:21 +0000
Message-ID: <34522.rc165723946@nixpkgs.nixlore.dev>
In-Reply-To: <34522.patch.2e8d620f047d@nixpkgs.nixlore.dev>
References: <34522@nixpkgs.nixlore.dev> <34522.patch.2e8d620f047d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34522#discussion_r165723946
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/infamousPlugins/default.nix b/pkgs/applications/audio/infamousPlugins/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    owner = "ssj71";
> +    repo = "infamousPlugins";
> +    rev = "v${version}";
> +    sha256 = "1pb7vmc703j25rnyx81cqlfzi66v7gm4a49s06dbgy8a66s1i2zl";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [ cairomm cmake lv2 libpthreadstubs libXdmcp libXft ntk pcre fftwFloat zita-resampler ];

Shouldn't cmake be in nativeBuildInputs too?
