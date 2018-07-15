From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitter: init at 4.1.0
Date: Sun, 15 Jul 2018 22:42:54 +0000
Message-ID: <43505.rc202556971@nixpkgs.nixlore.dev>
In-Reply-To: <43505.rc202555338@nixpkgs.nixlore.dev>
References: <43505@nixpkgs.nixlore.dev> <43505.rc202555338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43505#discussion_r202556971
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/gitter/default.nix b/pkgs/applications/networking/instant-messengers/gitter/default.nix
> @@ -0,0 +1,71 @@
> [...]
> +    genericName = meta.description;
> +    categories = "Network;InstantMessaging;";
> +  };
> +
> +  meta = with stdenv.lib; {
> +    description = "Where developers come to talk";
> +    downloadPage = "https://gitter.im/apps";
> +    license = licenses.mit;

Maybe https://gitlab.com/gitlab-org/gitter/webapp/blob/develop/LICENSE
