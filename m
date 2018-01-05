From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitlbee-discord: init at 2017-12-27
Date: Fri, 05 Jan 2018 20:44:59 +0000
Message-ID: <33212.rc159975941@nixpkgs.nixlore.dev>
In-Reply-To: <33212.rc159142410@nixpkgs.nixlore.dev>
References: <33212@nixpkgs.nixlore.dev> <33212.rc159142410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33212#discussion_r159975941
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/bitlbee-discord/default.nix b/pkgs/applications/networking/instant-messengers/bitlbee-discord/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  buildInputs = [ bitlbee glib ];
> +
> +  preConfigure = ''
> +    export BITLBEE_PLUGINDIR=$out/lib/bitlbee
> +    ./autogen.sh
> +  '';
> +
> +  meta = {

done
