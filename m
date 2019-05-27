From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srandrd: init at v0.6.0
Date: Mon, 27 May 2019 13:04:48 +0000
Message-ID: <62106.rc287783255@nixpkgs.nixlore.dev>
In-Reply-To: <62106.patch.ea8de8bbcfec@nixpkgs.nixlore.dev>
References: <62106@nixpkgs.nixlore.dev> <62106.patch.ea8de8bbcfec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62106#discussion_r287783255
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/srandrd/default.nix b/pkgs/tools/X11/srandrd/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "07r1ck2ijj30n19ylndgw75ly9k3815kj9inpxblfnjpwbbw6ic0";
> +  };
> +  buildInputs = [ libX11 libXrandr libXinerama ];
> +
> +  makeFlags = "PREFIX=$(out)";
> +
> +  meta = {
> +    homepage = https://github.com/jceb/srandrd;

```suggestion
    homepage = "https://github.com/jceb/srandrd";
```
