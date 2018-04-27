From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Implement standardized "use flags" for Nixpkgs
Date: Fri, 27 Apr 2018 00:06:33 +0000
Message-ID: <39580.rc184563524@nixpkgs.nixlore.dev>
In-Reply-To: <39580.rc184557449@nixpkgs.nixlore.dev>
References: <39580@nixpkgs.nixlore.dev> <39580.rc184557449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39580#discussion_r184563524
X-GitHub-Login: jtojnar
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

So is ALSA. See [this question](https://stackoverflow.com/questions/15526107/acronyms-in-camelcase) discussing the use of acronyms in identifiers. I do not really care which style we choose but the inconsistency is jarring.
