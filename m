From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix tests for Sshuttle on Darwin.
Date: Tue, 26 Sep 2017 06:19:14 +0000
Message-ID: <29757.rc140965575@nixpkgs.nixlore.dev>
In-Reply-To: <29757.rc140878418@nixpkgs.nixlore.dev>
References: <29757@nixpkgs.nixlore.dev> <29757.rc140878418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29757#discussion_r140965575
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/sshuttle/default.nix b/pkgs/tools/security/sshuttle/default.nix
> @@ -10,7 +10,7 @@ python3Packages.buildPythonApplication rec {
>      url = "mirror://pypi/s/sshuttle/${name}.tar.gz";
>    };
>  
> -  patches = [ ./sudo.patch ];
> +  patches = [ ./sudo.patch ./darwin.patch ];

done
