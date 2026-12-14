From: "evanwporter" <evanwporter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pyrefly: 1.4.1 -> 1.5.2
Date: Mon, 14 Dec 2026 06:02:25 +0000
Message-ID: <595980.rc4908924968@nixpkgs.nixlore.dev>
In-Reply-To: <595980.rc4899808874@nixpkgs.nixlore.dev>
References: <595980@nixpkgs.nixlore.dev> <595980.rc4899808874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595980#discussion_r4908924968
X-GitHub-Login: evanwporter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/py/pyrefly/package.nix b/pkgs/by-name/py/pyrefly/package.nix
> @@ -14,18 +14,18 @@
> [...]
> -    hash = "sha256-hzHMT9xZnBT8tYt7JeJd4dglCKmOc/2sfJmPHI2o4uU=";
> +    hash = "sha256-JcA/UGve8s0BjRj88NfE71ePvGTBNXtgqXkS66mfFkA=";
>    };
>  
>    buildAndTestSubdir = "pyrefly";
>  
> -  cargoHash = "sha256-PQ4O4gBDXouiKaBgH7RFrWSdM9gcBFBGJxcSA+n/BwI=";
> +  cargoHash = "sha256-cA/eaPjPaifQ8/Di7d949nKHJieuqVbytDeGYfgP/Uk=";

ah that's embarrassing. I wonder how I missed that.
