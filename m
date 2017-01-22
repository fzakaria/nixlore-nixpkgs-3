From: "alistairbill" <alistairbill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neofetch: init at 2.0.2
Date: Sun, 22 Jan 2017 20:35:14 +0000
Message-ID: <22036.rc97232939@nixpkgs.nixlore.dev>
In-Reply-To: <22036.rc97232865@nixpkgs.nixlore.dev>
References: <22036@nixpkgs.nixlore.dev> <22036.rc97232865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22036#discussion_r97232939
X-GitHub-Login: alistairbill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/neofetch/default.nix b/pkgs/tools/misc/neofetch/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +
> +  makeFlags = [
> +    "DESTDIR=$(out)"
> +    "PREFIX="
> +  ];
> +
> +  meta = {

Oh yep, thanks

I'll make the change now and squash the commit
