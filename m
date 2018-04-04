From: "MasseGuillaume" <MasseGuillaume@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Sublime dev
Date: Wed, 04 Apr 2018 07:19:34 +0000
Message-ID: <38383.rc179046308@nixpkgs.nixlore.dev>
In-Reply-To: <38383.rc178898901@nixpkgs.nixlore.dev>
References: <38383@nixpkgs.nixlore.dev> <38383.rc178898901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38383#discussion_r179046308
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/sublime/3/packages.nix b/pkgs/applications/editors/sublime/3/packages.nix
> @@ -0,0 +1,18 @@
> [...]
> +    } {};
> +
> +    sublime3 = common rec {
> +      buildVersion = "3143";
> +      x32sha256 = "0dgpx4wij2m77f478p746qadavab172166bghxmj7fb61nvw9v5i";
> +      x64sha256 = "06b554d2cvpxc976rvh89ix3kqc7klnngvk070xrs8wbyb221qcw";    
> +    } {};
> +  }

done: https://github.com/NixOS/nixpkgs/pull/38383/commits/45e72edb4298ff47cbcc69764e9b6fb53f2068c2
