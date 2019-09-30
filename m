From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hasmail: init at 2019-08-24
Date: Mon, 30 Sep 2019 10:20:59 +0000
Message-ID: <69866.rc329506544@nixpkgs.nixlore.dev>
In-Reply-To: <69866.patch.fb6dd16789f7@nixpkgs.nixlore.dev>
References: <69866@nixpkgs.nixlore.dev> <69866.patch.fb6dd16789f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69866#discussion_r329506544
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/hasmail/default.nix b/pkgs/applications/networking/mailreaders/hasmail/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    sha256 = "1p6kwa5xk1mb1fkkxz1b5rcyp5kb4zc8nfif1gk6fab6wbdj9ia1";
> +  };
> +
> +  modSha256 = "0z3asz7v1izg81f9xifx9s2sp5hly173hajsn9idi3bkv0h78is2";
> +
> +  buildInputs = [
> +    pkgconfig
> +    gobject-introspection

Do you need `wrapGAppsHook`? I've never looked at this program so I can't say. See https://github.com/NixOS/nixpkgs/pull/43150/files for documentation if required.
