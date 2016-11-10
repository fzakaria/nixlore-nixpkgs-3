From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 05:03:28 +0000
Message-ID: <16540.rc87329119@nixpkgs.nixlore.dev>
In-Reply-To: <16540.patch.437bdc5e4bc2@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.patch.437bdc5e4bc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87329119
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/toolchain.nix b/pkgs/development/tools/xcbuild/toolchain.nix
> @@ -0,0 +1,105 @@
> [...]
> +#   asa
> +#   cmpdylib (in cctools)
> +#   ctf_insert (in cctools)
> +#   dwarfdump
> +#   lorder
> +#   rebase
> +#   rpcgen (in developer_cmds)
> +#   what

rpcgen, what are now packaged in developer_cmds. The trick now is letting these be here and also letting developer_cmds depend on xcbuild.
