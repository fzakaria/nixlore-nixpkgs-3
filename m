From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Add mill build tool
Date: Tue, 27 Nov 2018 14:39:28 +0000
Message-ID: <51110.rc236690945@nixpkgs.nixlore.dev>
In-Reply-To: <51110.rc236650648@nixpkgs.nixlore.dev>
References: <51110@nixpkgs.nixlore.dev> <51110.rc236650648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51110#discussion_r236690945
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/mill/default.nix b/pkgs/development/tools/build-managers/mill/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    src = fetchurl {
> +     url = "https://github.com/lihaoyi/mill/releases/download/${version}/${version}";
> +     sha256 = "19ka81f6vjr85gd8cadn0fv0i0qcdspx2skslfksklxdxs2gasf8";
> +  };
> +   propagatedBuildInputs = [ jre ] ;
> +  buildInputs = [ makeWrapper gnused ] ;
> +   phases = "installPhase";
> +   installPhase = ''

of course! hehe, didn't think about that! Nice :-)
