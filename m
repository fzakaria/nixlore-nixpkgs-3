From: "jeaye" <jeaye@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] color_coded: init at 2017-10-30
Date: Fri, 29 Dec 2017 22:57:57 +0000
Message-ID: <33060.rc159109778@nixpkgs.nixlore.dev>
In-Reply-To: <33060.rc159109583@nixpkgs.nixlore.dev>
References: <33060@nixpkgs.nixlore.dev> <33060.rc159109583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33060#discussion_r159109778
X-GitHub-Login: jeaye
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vim-plugins/default.nix b/pkgs/misc/vim-plugins/default.nix
> @@ -941,6 +942,35 @@ rec {
> [...]
> +    name = "color_coded-2017-10-30";
> +    src = fetchgit {
> +      url = "https://github.com/jeaye/color_coded";
> +      rev = "cb356b083362ea6f15bc690c5eb10b01326ad169";
> +      sha256 = "0l46ar1b3vy7gbrq2ic734vvw7zcvw6ar78zyhwz55h2lxfh89aq";
> +    };
> +    dependencies = [];
> +    buildInputs = [

I tried that initially and found that my `additional-nix-code/color_coded` wasn't being used at all; didn't find any further documentation and I see other plugins in `default.nix` are specifying their build inputs, so I went ahead with it.
