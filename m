From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Sun, 19 May 2019 12:46:10 +0000
Message-ID: <61438.rc285378796@nixpkgs.nixlore.dev>
In-Reply-To: <61438.rc284807753@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev> <61438.rc284807753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#discussion_r285378796
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/scylladb/default.nix b/pkgs/servers/scylladb/default.nix
> @@ -0,0 +1,106 @@
> [...]
> +  patches = [ ./seastar-configure-script-paths.patch ];
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +
> +  buildInputs = [
> +   python3Packages.pyparsing
> +   python3
> +   gcc8

Cool, didn't know that!
