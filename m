From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rasm: init at 0.117
Date: Sun, 17 Nov 2019 09:13:59 +0000
Message-ID: <73518.rc347125607@nixpkgs.nixlore.dev>
In-Reply-To: <73518.patch.69b55de2fa38@nixpkgs.nixlore.dev>
References: <73518@nixpkgs.nixlore.dev> <73518.patch.69b55de2fa38@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73518#discussion_r347125607
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rasm/default.nix b/pkgs/development/compilers/rasm/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  buildInputs = [ unzip ];
> +  
> +  buildPhase = ''
> +      # according to official documentation 
> +      cc rasm_v*.c -O2 -lm -lrt -march=native -o rasm
> +  '';
> +
> +  outputs = [ "out" ];

default
```suggestion
```
