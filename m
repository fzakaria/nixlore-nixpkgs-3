From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gcsfuse: init at v0.19.0
Date: Mon, 26 Sep 2016 16:03:39 +0000
Message-ID: <18980.rc80510288@nixpkgs.nixlore.dev>
In-Reply-To: <18980.patch.3f61b437ef49@nixpkgs.nixlore.dev>
References: <18980@nixpkgs.nixlore.dev> <18980.patch.3f61b437ef49@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18980#discussion_r80510288
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/gcsfuse/default.nix b/pkgs/tools/filesystems/gcsfuse/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +    sha256 = "1lj9czippsgkhr8y3r7vwxgc8i952v76v1shdv10p43gsxwyyi9a";
> +  };
> +
> +  # Fully vendored, apparently.
> +  goDeps = null;
> +
> +  # TODO: add metadata https://nixos.org/nixpkgs/manual/#sec-standard-meta-attributes
> +  meta = {

this need also to be filled: At least: license, maintainer, homepage and description
