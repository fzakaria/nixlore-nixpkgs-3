From: "esteve" <esteve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] tangled-knot, tangled-bobbin, tangled-spindle: init at 1.20.2
Date: Tue, 22 Dec 2026 12:37:26 +0000
Message-ID: <605737.rc5017204097@nixpkgs.nixlore.dev>
In-Reply-To: <605737.rc5014328222@nixpkgs.nixlore.dev>
References: <605737@nixpkgs.nixlore.dev> <605737.rc5014328222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605737#discussion_r5017204097
X-GitHub-Login: esteve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222123726.giCJ0z8AAl4mEg9ksovWqDUixXuLEivqEsZBfvd-gbw@z>

> diff --git a/pkgs/by-name/ta/tangled-knot/package.nix b/pkgs/by-name/ta/tangled-knot/package.nix
> @@ -0,0 +1,77 @@
> [...]
> +  zstd,
> +  rust-jemalloc-sys,
> +  sqlite,
> +  cacert,
> +  gitMinimal,
> +  writableTmpDirAsHomeHook,
> +  nix-update-script,
> +  nixosTests,

I wasn't sure about packaging this knot-migrate, because the Go version of knot hadn't been released for nixpkgs before, but added it anyway in case someone wants to move their custom setup to Nix.
