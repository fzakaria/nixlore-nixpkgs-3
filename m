From: "colonelpanic8" <colonelpanic8@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitter: init at 4.1.0
Date: Sun, 15 Jul 2018 23:57:57 +0000
Message-ID: <43505.rc202559180@nixpkgs.nixlore.dev>
In-Reply-To: <43505.rc202555338@nixpkgs.nixlore.dev>
References: <43505@nixpkgs.nixlore.dev> <43505.rc202555338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43505#discussion_r202559180
X-GitHub-Login: colonelpanic8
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

@ryantm yeah, pretty close, although that is for the web app. This is the desktop app license: https://gitlab.com/gitlab-org/gitter/desktop/blob/master/LICENSE.md
