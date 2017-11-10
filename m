From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libertinus: init at 6.4
Date: Fri, 10 Nov 2017 19:43:33 +0000
Message-ID: <31461.rc150322119@nixpkgs.nixlore.dev>
In-Reply-To: <31461.rc150314004@nixpkgs.nixlore.dev>
References: <31461@nixpkgs.nixlore.dev> <31461.rc150314004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31461#discussion_r150322119
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/libertinus/default.nix b/pkgs/data/fonts/libertinus/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  '';
> +
> +  outputHashAlgo = "sha256";
> +  outputHashMode = "recursive";
> +  outputHash = "1fjk3vmixl1gmjn0cj5jyc4r933mqm9wrb6kn447nisxmkvn379j";
> +
> +  meta = with stdenv.lib; {
> +    description = "Libertinus fonts is a fork of the Linux Libertine and Linux Biolinum fonts that started as an OpenType math companion of the Libertine font family, but grown as a full fork to address some of the bugs in the fonts.";

Is there a rule of thumb for how long descriptions should be?
