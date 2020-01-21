From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleprompter: init at 2.3.4
Date: Tue, 21 Jan 2020 15:50:37 +0000
Message-ID: <78130.rc369082745@nixpkgs.nixlore.dev>
In-Reply-To: <78130.patch.61894b1340f2@nixpkgs.nixlore.dev>
References: <78130@nixpkgs.nixlore.dev> <78130.patch.61894b1340f2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78130#discussion_r369082745
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/teleprompter/default.nix b/pkgs/applications/misc/teleprompter/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +     type = "Application";
> +     desktopName = "Teleprompter";
> +  };
> +
> +  meta = with lib; {
> +    description = "The most complete, free, teleprompter app on the web";
> +    license = [ licenses.gpl3 ];
> +    homepage = "https://www.precice.org://github.com/ImaginarySense/Teleprompter-Core";

bruh
