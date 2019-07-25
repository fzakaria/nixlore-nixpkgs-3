From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] scylladb: init at 3.0.5
Date: Thu, 25 Jul 2019 03:39:54 +0000
Message-ID: <61438.rc307103325@nixpkgs.nixlore.dev>
In-Reply-To: <61438.rc304369262@nixpkgs.nixlore.dev>
References: <61438@nixpkgs.nixlore.dev> <61438.rc304369262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61438#discussion_r307103325
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/scylladb/default.nix b/pkgs/servers/scylladb/default.nix
> @@ -0,0 +1,100 @@
> +{ stdenv,
> +  fetchgit,
> +  python3Packages,
> +  python3,

Thank you good point, removed `python3`.
