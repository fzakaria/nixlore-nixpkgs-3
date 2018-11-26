From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edex-ui: init at 2.2.2
Date: Mon, 26 Nov 2018 19:26:10 +0000
Message-ID: <51006.rc236393703@nixpkgs.nixlore.dev>
In-Reply-To: <51006.patch.b3e4a426fa0d@nixpkgs.nixlore.dev>
References: <51006@nixpkgs.nixlore.dev> <51006.patch.b3e4a426fa0d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51006#discussion_r236393703
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21997,6 +21997,30 @@ with pkgs;
>  
>    dpkg = callPackage ../tools/package-management/dpkg { };
>  
> +  edex-ui = let

Can't this be moved inside the derivation, as to not clutter `all-packages.nix` ? I mean the `let .. in` part
