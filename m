From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pxview: init at 0.2.5
Date: Sat, 18 Apr 2020 04:06:31 +0000
Message-ID: <78352.rc410603966@nixpkgs.nixlore.dev>
In-Reply-To: <78352.patch.88246c57fc15@nixpkgs.nixlore.dev>
References: <78352@nixpkgs.nixlore.dev> <78352.patch.88246c57fc15@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78352#discussion_r410603966
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/pxlib/default.nix b/pkgs/development/libraries/pxlib/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +    sha256 = "1yafwz4z5h30hqvk51wpgbjlmq9f2z2znvfim87ydrfrqfjmi6sz";
> +  };
> +
> +  buildInputs = [ intltool ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Library to read and write Paradox files";
> +    homepage = http://pxlib.sourceforge.net/;

```suggestion
    homepage = "http://pxlib.sourceforge.net/";
```
