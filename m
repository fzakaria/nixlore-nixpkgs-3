From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x11spice: init at 2019-08-20
Date: Sat, 05 Oct 2019 09:10:13 +0000
Message-ID: <69887.rc331739863@nixpkgs.nixlore.dev>
In-Reply-To: <69887.rc331703366@nixpkgs.nixlore.dev>
References: <69887@nixpkgs.nixlore.dev> <69887.rc331703366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69887#discussion_r331739863
X-GitHub-Login: rnhmjoj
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

No, it's nothing automatic: I have been formatting like this since I started contributing in 2015, which is a habit I got from writing haskell.
Since you are the second reviewer that recently disliked it I'm just going to drop it. I'm just surprised that no one ever mentioned this before (I did around 300 PRs) if it's not generally accepted.
