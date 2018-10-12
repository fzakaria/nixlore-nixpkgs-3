From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kind: init at 2ae73f8e
Date: Fri, 12 Oct 2018 09:22:00 +0000
Message-ID: <47967.rc224723305@nixpkgs.nixlore.dev>
In-Reply-To: <47967.patch.6124447a544f@nixpkgs.nixlore.dev>
References: <47967@nixpkgs.nixlore.dev> <47967.patch.6124447a544f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47967#discussion_r224723305
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kind/default.nix b/pkgs/development/tools/kind/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    repo = "kind";
> +    sha256 = "0bg3y35sc1c73z4rfq11x1jz340786q91ywm165ri7vx280ffjgh";
> +  };
> +
> +  goPackagePath = "sigs.k8s.io/kind";
> +  excludedPackages = "images/base/entrypoint";
> +
> +  outputs = [ "bin" "out" ];

This is the default I think.
