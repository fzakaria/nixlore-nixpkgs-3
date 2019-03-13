From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] initial ghidra-9.0
Date: Wed, 13 Mar 2019 14:15:54 +0000
Message-ID: <56959.rc265147633@nixpkgs.nixlore.dev>
In-Reply-To: <56959.patch.2385d153bab7@nixpkgs.nixlore.dev>
References: <56959@nixpkgs.nixlore.dev> <56959.patch.2385d153bab7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56959#discussion_r265147633
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ghidra/default.nix b/pkgs/tools/security/ghidra/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +      --prefix PATH : ${lib.makeBinPath [ openjdk11 ]}
> +  '';
> +
> +  meta = with lib; {
> +    description = "A software reverse engineering (SRE) suite of tools developed by NSA's Research Directorate in support of the Cybersecurity mission";
> +    platforms = [ "x86_64-linux" ];
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.ck3d ];

Could also include the homepage.
