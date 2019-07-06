From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galario: init at 1.2.1
Date: Sat, 06 Jul 2019 14:07:30 +0000
Message-ID: <63853.rc300832357@nixpkgs.nixlore.dev>
In-Reply-To: <63853.rc298350966@nixpkgs.nixlore.dev>
References: <63853@nixpkgs.nixlore.dev> <63853.rc298350966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63853#discussion_r300832357
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -23028,6 +23028,8 @@ in
>  
>    fityk = callPackage ../applications/science/misc/fityk { };
>  
> +  galario = callPackage ../applications/science/astronomy/galario { };

Then I'd move it to `pkgs/development/libraries`. If it's a library it doesn't belong in the applications directory.
