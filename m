From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdirsyncerStable: init at 0.16.7
Date: Fri, 05 Apr 2019 11:43:02 +0000
Message-ID: <59010.rc272551074@nixpkgs.nixlore.dev>
In-Reply-To: <59010.r223227656@nixpkgs.nixlore.dev>
References: <59010@nixpkgs.nixlore.dev> <59010.r223227656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59010#discussion_r272551074
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vdirsyncerStable/default.nix b/pkgs/tools/misc/vdirsyncerStable/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    export PYTHONPATH=$out/${python3Packages.python.sitePackages}:$PYTHONPATH
> +    make DETERMINISTIC_TESTS=true test
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/pimutils/vdirsyncer;
> +    description = "Synchronize calendars and contacts";
> +    maintainers = with maintainers; [ matthiasbeyer ];

??
