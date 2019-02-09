From: "tilpner" <tilpner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slirp4netns: init at v0.3.0-alpha.2
Date: Sat, 09 Feb 2019 17:53:40 +0000
Message-ID: <55446.rc255307051@nixpkgs.nixlore.dev>
In-Reply-To: <55446.rc255300317@nixpkgs.nixlore.dev>
References: <55446@nixpkgs.nixlore.dev> <55446.rc255300317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55446#discussion_r255307051
X-GitHub-Login: tilpner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/slirp4netns/default.nix b/pkgs/applications/virtualization/slirp4netns/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  nativeBuildInputs = [ autoreconfHook ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/rootless-containers/slirp4netns;
> +    description = "User-mode networking for unprivileged network namespaces";
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;

No, not really. I needed it for an experiment, but I probably won't continue using it.
