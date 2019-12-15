From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinnamon.cjs: init at 4.4.0
Date: Sun, 15 Dec 2019 04:08:42 +0000
Message-ID: <75680.rc357952141@nixpkgs.nixlore.dev>
In-Reply-To: <75680.patch.7238168f4f49@nixpkgs.nixlore.dev>
References: <75680@nixpkgs.nixlore.dev> <75680.patch.7238168f4f49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75680#discussion_r357952141
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/cinnamon/cjs/default.nix b/pkgs/desktops/cinnamon/cjs/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "linuxmint";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0q5h2pbwysc6hwq5js3lwi6zn7i5qjjy070ynfhfn3z69lw5iz2d";
> +  };
> +
> +  buildInputs = [

are we sure these are all correct?
https://github.com/linuxmint/cjs/blob/master/debian/control#L9

`dbus-glib` I don't see.
