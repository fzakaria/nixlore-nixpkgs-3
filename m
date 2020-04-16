From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nix-prefetch: 0.3.0 -> 0.3.1
Date: Thu, 16 Apr 2020 11:46:13 +0000
Message-ID: <85367.rc409492303@nixpkgs.nixlore.dev>
In-Reply-To: <85367.patch.5894f3990c51@nixpkgs.nixlore.dev>
References: <85367@nixpkgs.nixlore.dev> <85367.patch.5894f3990c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85367#discussion_r409492303
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix-prefetch/default.nix b/pkgs/tools/package-management/nix-prefetch/default.nix
> @@ -1,67 +1,68 @@
> [...]
>    '';
>  
>    meta = with stdenv.lib; {
>      description = "Prefetch any fetcher function call, e.g. package sources";
> -    homepage = "https://github.com/msteen/nix-prefetch";
>      license = licenses.mit;
>      maintainers = with maintainers; [ msteen ];
> -    platforms = platforms.all;

Is this removed because it is the default? Just so I know for future reference.
