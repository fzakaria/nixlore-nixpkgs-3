From: "Bailey-Moir" <Bailey-Moir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Fri, 11 Dec 2026 08:52:12 +0000
Message-ID: <600199.rc4885382524@nixpkgs.nixlore.dev>
In-Reply-To: <600199.patch.dbbb3589e861@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev> <600199.patch.dbbb3589e861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#discussion_r4885382524
X-GitHub-Login: Bailey-Moir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211085212.Am_uSQViwlS9oxOcf9t9UFo_fai-Y3c-2IH8TcjV_kA@z>

> diff --git a/pkgs/development/python-modules/dedalus/default.nix b/pkgs/development/python-modules/dedalus/default.nix
> @@ -0,0 +1,120 @@
> [...]
> +    OMP_NUM_THREADS = 1;
> +    NUMEXPR_MAX_THREADS = 1;
> +  };
> +
> +  buildInputs = [
> +    openmpi
> +    fftw'
> +  ];

Ok. Did you see my prior comment above?
"Sorry there has been a miscommunication. All the comments I resolved without comment were ones I had already fixed locally after reading through your stuff, but hadn't committed yet, as I was waiting to confirm the buildInputs thing."
