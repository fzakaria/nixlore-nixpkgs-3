From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgadmin3: 1.22.1 -> 1.22.2
Date: Thu, 12 Oct 2017 17:58:44 +0000
Message-ID: <30329.rc144364759@nixpkgs.nixlore.dev>
In-Reply-To: <30329.rc144248857@nixpkgs.nixlore.dev>
References: <30329@nixpkgs.nixlore.dev> <30329.rc144248857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30329#discussion_r144364759
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/pgadmin/default.nix b/pkgs/applications/misc/pgadmin/default.nix
> @@ -2,17 +2,19 @@
> [...]
> +    sha256 = "1b24b356h8z188nci30xrb57l7kxjqjnh6dq9ws638phsgiv0s4v";
>    };
>  
>    enableParallelBuilding = true;
>  
>    buildInputs = [ postgresql wxGTK openssl zlib ];
>  
> +  patches = [ ./843344.patch ];

Ah, great point!
