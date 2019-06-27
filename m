From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galario: init at 1.2.1
Date: Thu, 27 Jun 2019 20:16:25 +0000
Message-ID: <63853.rc298351714@nixpkgs.nixlore.dev>
In-Reply-To: <63853.rc298350966@nixpkgs.nixlore.dev>
References: <63853@nixpkgs.nixlore.dev> <63853.rc298350966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63853#discussion_r298351714
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23028,6 +23028,8 @@ in
>  
>    fityk = callPackage ../applications/science/misc/fityk { };
>  
> +  galario = callPackage ../applications/science/astronomy/galario { };

In fact I'd suggest you move it to the `python-modules/` directory completely.
