From: "rawkode" <rawkode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bibata-cursors: 0.4.1
Date: Wed, 12 Dec 2018 15:46:46 +0000
Message-ID: <51871.rc241067969@nixpkgs.nixlore.dev>
In-Reply-To: <51871.rc241051965@nixpkgs.nixlore.dev>
References: <51871@nixpkgs.nixlore.dev> <51871.rc241051965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51871#discussion_r241067969
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/bibata-cursors/default.nix b/pkgs/data/icons/bibata-cursors/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    }
> +  '';
> +
> +  postPatch = ''
> +    patchShebangs .
> +  '';
> +
> +  buildInputs  = [

Resolved. I did read the docs, but I had no idea what the difference between the `*buildInput`'s were
