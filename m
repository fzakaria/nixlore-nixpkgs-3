From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gImageReader: init at 3.2.99 [rdy]
Date: Tue, 18 Sep 2018 19:20:24 +0000
Message-ID: <46844.rc218561635@nixpkgs.nixlore.dev>
In-Reply-To: <46844.patch.efbf9afb17cc@nixpkgs.nixlore.dev>
References: <46844@nixpkgs.nixlore.dev> <46844.patch.efbf9afb17cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46844#discussion_r218561635
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gImageReader/default.nix b/pkgs/applications/misc/gImageReader/default.nix
> @@ -0,0 +1,68 @@
> [...]
> +    owner= "manisandro";
> +    repo = "gImageReader";
> +    rev = "v${version}";
> +    sha256 = "19dbxq83j77lbvi10a8x0xxgw5hbsqyc852c196zzvmwk3km6pnc";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake ninja

At least pkgconfig and intltool belong here as well.
