From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpcui: init at 0.2.0
Date: Fri, 12 Jul 2019 01:33:02 +0000
Message-ID: <64644.rc302799114@nixpkgs.nixlore.dev>
In-Reply-To: <64644.patch.d4858a01e16e@nixpkgs.nixlore.dev>
References: <64644@nixpkgs.nixlore.dev> <64644.patch.d4858a01e16e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64644#discussion_r302799114
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/grpcui/default.nix b/pkgs/tools/networking/grpcui/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "0h4xpyd6phj3svjzxh6nd98ym81x4a2v6jxcnqj4psjinwd4p3md";
> +  };
> +  
> +  modSha256 = "1hsq2gfhscl4wvld346xrp018sb1g3xvga3d8chlbgw93rmhhszb";
> +
> +  meta = with lib; {
> +    description = "An interactive web UI for gRPC, along the lines of postman";
> +    homepage = https://github.com/fullstorydev/grpcui;

Please quote if you don't mind.
