From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quantum-espresso, siesta init packages for density functional theory calculations
Date: Fri, 14 Sep 2018 11:32:52 +0000
Message-ID: <46583.rc217683010@nixpkgs.nixlore.dev>
In-Reply-To: <46583.patch.a2bc529f224b@nixpkgs.nixlore.dev>
References: <46583@nixpkgs.nixlore.dev> <46583.patch.a2bc529f224b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46583#discussion_r217683010
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/siesta/default.nix b/pkgs/applications/science/chemistry/siesta/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +         accuracy and cost can be tuned in a wide range, from quick
> +         exploratory calculations to highly accurate simulations
> +         matching the quality of other approaches, such as plane-wave
> +         and all-electron methods.
> +      '';
> +    homepage = https://www.quantum-espresso.org/;
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;

`[ "x86_64-linux" ]`
