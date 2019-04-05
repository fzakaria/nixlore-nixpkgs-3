From: "loewenheim" <loewenheim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vdirsyncerStable: init at 0.16.7
Date: Fri, 05 Apr 2019 18:47:05 +0000
Message-ID: <59010.rc272704274@nixpkgs.nixlore.dev>
In-Reply-To: <59010.rc272614256@nixpkgs.nixlore.dev>
References: <59010@nixpkgs.nixlore.dev> <59010.rc272614256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59010#discussion_r272704274
X-GitHub-Login: loewenheim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vdirsyncer/stable.nix b/pkgs/tools/misc/vdirsyncer/stable.nix
> @@ -0,0 +1,55 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = https://github.com/pimutils/vdirsyncer;
> +    description = "Synchronize calendars and contacts";
> +    platforms = platforms.all;
> +    license = licenses.mit;
> +  };

In that case, should I just add myself to the maintainer list?
