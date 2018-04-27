From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Implement standardized "use flags" for Nixpkgs
Date: Fri, 27 Apr 2018 14:30:21 +0000
Message-ID: <39580.rc184705075@nixpkgs.nixlore.dev>
In-Reply-To: <39580.rc184557449@nixpkgs.nixlore.dev>
References: <39580@nixpkgs.nixlore.dev> <39580.rc184557449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39580#discussion_r184705075
X-GitHub-Login: Anton-Latukha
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

Yes. That only first letter capitalizes also bothered me in `camelCase`.
But it is a trade-off for `thisHTTPSUIFFMPEGNames` being readable.

Since I have a love towards descriptive names, I adopted this `thisHttpsUiFfmpegNames`.

https://github.com/NixOS/nixpkgs/search?utf8=%E2%9C%93&q=withgtk+OR+usegtk+OR+withqt+OR+useqt+OR+withalsa+OR+usealsa&type=
