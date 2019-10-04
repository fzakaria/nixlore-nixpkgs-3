From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x11spice: init at 2019-08-20
Date: Fri, 04 Oct 2019 22:13:16 +0000
Message-ID: <69887.rc331703366@nixpkgs.nixlore.dev>
In-Reply-To: <69887.patch.92133597ec25@nixpkgs.nixlore.dev>
References: <69887@nixpkgs.nixlore.dev> <69887.patch.92133597ec25@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69887#discussion_r331703366
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/x11spice/default.nix b/pkgs/tools/X11/x11spice/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +  version = "2019-08-20";
> +
> +  src = fetchFromGitLab {
> +    domain = "gitlab.freedesktop.org";
> +    owner  = "spice";
> +    repo   = "x11spice";
> +    rev    = "51d2a8ba3813469264959bb3ba2fc6fe08097be6";
> +    sha256 = "0va5ix14vnqch59gq8wvrhw6q0w0n27sy70xx5kvfj2cl0h1xpg8";

I'm personally not a big fan of this indentation style, it either creates unnecessary diff noise when adding a new attribute which is longer or it gets weird. If we now have something to automatically format things like this, I would be happy for a heads up. If you really prefer this style of indent I would also let it pass
