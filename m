From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-jsonnet: init at v0.13.0
Date: Tue, 07 May 2019 15:04:28 +0000
Message-ID: <60529.rc281677328@nixpkgs.nixlore.dev>
In-Reply-To: <60529.patch.e3e32c202814@nixpkgs.nixlore.dev>
References: <60529@nixpkgs.nixlore.dev> <60529.patch.e3e32c202814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60529#discussion_r281677328
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/go-jsonnet/default.nix b/pkgs/development/compilers/go-jsonnet/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    owner = "google";
> +    repo = "go-jsonnet";
> +    sha256 = "1cx50f9g4cp6xng75qgkf3xfcmlg31p8v2ii0lfsdpd0gnizypns";
> +    fetchSubmodules = true;
> +  };
> +
> +  meta = {
> +    description = "An implementation of Jsonnet in pure Go.";

No dot at the end
