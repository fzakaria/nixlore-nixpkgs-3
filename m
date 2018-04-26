From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Implement standardized "use flags" for Nixpkgs
Date: Thu, 26 Apr 2018 23:59:44 +0000
Message-ID: <39580.rc184562581@nixpkgs.nixlore.dev>
In-Reply-To: <39580.rc184557449@nixpkgs.nixlore.dev>
References: <39580@nixpkgs.nixlore.dev> <39580.rc184557449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39580#discussion_r184562581
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/options.nix b/pkgs/top-level/options.nix
> @@ -0,0 +1,128 @@
> [...]
> +    description = ''
> +
> +      Whether to compile packages with support for the Qt graphical toolkit
> +
> +    '';
> +  };
> +
> +  withGTK = mkOption {

We can do that although I'm not quite sure if that's better. GTK is usually capitilized.
