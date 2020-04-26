From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmerfem: init at release-8.4
Date: Sun, 26 Apr 2020 02:13:03 +0000
Message-ID: <85962.rc415191557@nixpkgs.nixlore.dev>
In-Reply-To: <85962.rc415189986@nixpkgs.nixlore.dev>
References: <85962@nixpkgs.nixlore.dev> <85962.rc415189986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85962#discussion_r415191557
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/elmerfem/default.nix b/pkgs/applications/science/physics/elmerfem/default.nix
> @@ -0,0 +1,50 @@
> [...]
> +    rev = "release-${version}";
> +    sha256 = "0vk31lplxlng173q8jjcpbyj1gaf98jvkqjvi9077d1nslya7vpm";
> +  };
> +
> +  hardeningDisable = [ "format" ];
> +
> +  nativeBuildInputs = [ cmake pkg-config git ];
> +  #nativeBuildInputs = [ autoreconfHook ];

Huh, I thought I had fixed this. Must have been working in the wrong branch.
