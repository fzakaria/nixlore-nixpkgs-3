From: "xiorcale" <xiorcale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] ephemeral: init at 5.1.0
Date: Sat, 18 May 2019 22:36:19 +0000
Message-ID: <61665.rc285358145@nixpkgs.nixlore.dev>
In-Reply-To: <61665.rc285348236@nixpkgs.nixlore.dev>
References: <61665@nixpkgs.nixlore.dev> <61665.rc285348236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61665#discussion_r285358145
X-GitHub-Login: xiorcale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ephemeral/default.nix b/pkgs/applications/networking/browsers/ephemeral/default.nix
> @@ -0,0 +1,62 @@
> [...]
> +    sha256 = "1wfrbbdw429q2mkycn87fhci0jidcsflk5f2lbzfzccbcs8msffz";
> +  };
> +
> +  nativeBuildInputs = [
> +    desktop-file-utils
> +    gettext
> +    hicolor-icon-theme
> +    libgee

I change it as @worldofpeace said, but even though, the https problem seems to remain. 

ps: it seems that other commit that I pulled from upstream on my fork have been pushed with my PR, any tips on how I can remove them to clean the PR ?
