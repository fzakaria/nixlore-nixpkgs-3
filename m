From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lazydocker: init at 0.5
Date: Fri, 05 Jul 2019 01:53:56 +0000
Message-ID: <64320.rc300520476@nixpkgs.nixlore.dev>
In-Reply-To: <64320.patch.1658e843dbf5@nixpkgs.nixlore.dev>
References: <64320@nixpkgs.nixlore.dev> <64320.patch.1658e843dbf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64320#discussion_r300520476
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lazydocker/default.nix b/pkgs/tools/misc/lazydocker/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = "lazydocker";
> +    rev = "v${version}";
> +    sha256 = "0f062xn58dbci22pg6y4ifcdfs8whzlv2jjprxxk2ygzixrrjwnc";
> +  };
> +
> +  modSha256 = "02n0lg28icy11a2j2rrlmp70blby0kmjas5j48jwh9h9a0yplqic";
> +
> +  subPackages = [ "." ];

Is this required? What if you remove it?
