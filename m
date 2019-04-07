From: "loewenheim" <loewenheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdirsyncerStable: init at 0.16.7
Date: Sun, 07 Apr 2019 09:32:23 +0000
Message-ID: <59010.rc272826004@nixpkgs.nixlore.dev>
In-Reply-To: <59010.rc272803099@nixpkgs.nixlore.dev>
References: <59010@nixpkgs.nixlore.dev> <59010.rc272803099@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59010#discussion_r272826004
X-GitHub-Login: loewenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vdirsyncer/stable.nix b/pkgs/tools/misc/vdirsyncer/stable.nix
> @@ -0,0 +1,52 @@
> [...]
> +    make DETERMINISTIC_TESTS=true test
> +  '';
> +
> +  meta = with lib; {
> +    homepage = https://github.com/pimutils/vdirsyncer;
> +    description = "Synchronize calendars and contacts";
> +    license = licenses.mit;
> +    maintainers = [ loewenheim ];

Thank you. Is it possible to run the check on my machine so I can see if it works?
