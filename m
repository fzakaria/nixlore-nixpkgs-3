From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mediathekview: 9 -> 13.2.1
Date: Fri, 18 Jan 2019 11:06:17 +0000
Message-ID: <38964.rc249005282@nixpkgs.nixlore.dev>
In-Reply-To: <38964.patch.c18c25f0e909@nixpkgs.nixlore.dev>
References: <38964@nixpkgs.nixlore.dev> <38964.patch.c18c25f0e909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38964#discussion_r249005282
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23077,8 +23079,6 @@ in
>  
>    zap = callPackage ../tools/networking/zap { };
>  
> -  zdfmediathk = callPackage ../applications/video/zdfmediathk { };

Can you add an alias in pkgs/top-level/aliases.nix?
