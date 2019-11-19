From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zplugin:init at 2.3
Date: Tue, 19 Nov 2019 21:31:10 +0000
Message-ID: <73764.rc348178739@nixpkgs.nixlore.dev>
In-Reply-To: <73764.patch.e949b2709980@nixpkgs.nixlore.dev>
References: <73764@nixpkgs.nixlore.dev> <73764.patch.e949b2709980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73764#discussion_r348178739
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/zplugin/default.nix b/pkgs/shells/zsh/zplugin/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +    find zmodules/ -type d -exec install -dm 755 "{}" "$outdir/{}" \;
> +    find zmodules/ -type f -exec install -m 744 "{}" "$outdir/{}" \;
> +
> +  '';
> +  #TODO:doc output
> +  
> +  meta = with lib; {
> +    license = licenses.mit;

license is listed twice 
```suggestion
```
