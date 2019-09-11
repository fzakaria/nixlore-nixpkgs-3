From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] editorconfig-checker: init at 2.0.2
Date: Wed, 11 Sep 2019 11:24:35 +0000
Message-ID: <68476.rc323188631@nixpkgs.nixlore.dev>
In-Reply-To: <68476.patch.52e1c192f5fc@nixpkgs.nixlore.dev>
References: <68476@nixpkgs.nixlore.dev> <68476.patch.52e1c192f5fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68476#discussion_r323188631
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/editorconfig-checker/default.nix b/pkgs/development/tools/misc/editorconfig-checker/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  modSha256 = "09b1v9gyh6827yqlfxxxq3lcqhd5snn3n7gdlbjmga3wyp2x4g2r";
> +
> +  meta = with lib; {
> +    description = "A tool to verify that your files are in harmony with your .editorconfig";
> +    homepage = "https://editorconfig-checker.github.io/";
> +    license = lib.licenses.mit;

```suggestion
    license = licenses.mit;
```
