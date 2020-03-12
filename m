From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cbeams: init at 1.0.3
Date: Thu, 12 Mar 2020 10:49:32 +0000
Message-ID: <82007.rc391538927@nixpkgs.nixlore.dev>
In-Reply-To: <82007.rc389391705@nixpkgs.nixlore.dev>
References: <82007@nixpkgs.nixlore.dev> <82007.rc389391705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82007#discussion_r391538927
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cbeams/default.nix b/pkgs/misc/cbeams/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  postPatch = ''
> +    sed -i "s/docopt==0.6.1/docopt/; s/blessings==1.6/blessings/" setup.py
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/tartley/cbeams";
> +    description = "I've seen things you people wouldn't believe.";

@jtojnar: Thanks for your feedback. I have changed the description from the repository's one to an adaption of the AUR's description.
