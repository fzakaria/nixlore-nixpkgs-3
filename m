From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] syncthingtray: init at 0.9.1
Date: Tue, 30 Jul 2019 13:27:40 +0000
Message-ID: <65480.rc308719859@nixpkgs.nixlore.dev>
In-Reply-To: <65480.rc308495724@nixpkgs.nixlore.dev>
References: <65480@nixpkgs.nixlore.dev> <65480.rc308495724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65480#discussion_r308719859
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/syncthingtray/default.nix b/pkgs/applications/misc/syncthingtray/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    ++ lib.optional enableKioPlugin kio
> +    ++ lib.optional enablePlasmoid extra-cmake-modules
> +    ++ lib.optional enablePlasmoid plasma-framework
> +  ;
> +
> +  nativeBuildInputs = [ cmake qttools ];
> +
> +  cmakeFlags = [

What's funny here?
