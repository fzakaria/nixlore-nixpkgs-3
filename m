From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyprof2calltree: init at 1.4.3
Date: Mon, 29 Jan 2018 18:41:42 +0000
Message-ID: <34379.rc164524273@nixpkgs.nixlore.dev>
In-Reply-To: <34379.rc164449783@nixpkgs.nixlore.dev>
References: <34379@nixpkgs.nixlore.dev> <34379.rc164449783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34379#discussion_r164524273
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/profiling/pyprof2calltree/default.nix b/pkgs/development/tools/profiling/pyprof2calltree/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  version = "1.4.3";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "38a0774f7716d5303d4c57ff89ec24258154942666e4404558f6ac10f8bb1e52";
> +  };
> +
> +  doCheck = false;

Is `doCheck = false;` (with a comment) an option then? I can raise an issue upstream, but it's not my package.
