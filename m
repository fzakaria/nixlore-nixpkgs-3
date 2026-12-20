From: "dramforever" <dramforever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nolibc: init
Date: Sun, 20 Dec 2026 01:18:34 +0000
Message-ID: <402322.rc4990807218@nixpkgs.nixlore.dev>
In-Reply-To: <402322.rc4990527937@nixpkgs.nixlore.dev>
References: <402322@nixpkgs.nixlore.dev> <402322.rc4990527937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/402322#discussion_r4990807218
X-GitHub-Login: dramforever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/no/nolibc/package.nix b/pkgs/by-name/no/nolibc/package.nix
> @@ -0,0 +1,66 @@
> [...]
> +      echo "Doing a running test"
> +      ./hello-world
> +    '';
> +
> +  meta = {
> +    description = "Libc alternative for minimal programs with very limited requirements";
> +    homepage = "https://git.kernel.org/pub/scm/linux/kernel/git/nolibc/linux-nolibc.git";
> +    license = lib.licenses.mit; # Actually LGPL-2.1 OR MIT

It would yeah. This PR pre-dates #468378 which is why i didn't use it at first.
