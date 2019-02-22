From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] shab: init at 1.0.0
Date: Fri, 22 Feb 2019 12:25:34 +0000
Message-ID: <56164.rc259321407@nixpkgs.nixlore.dev>
In-Reply-To: <56164.patch.4afe7f0a2d4f@nixpkgs.nixlore.dev>
References: <56164@nixpkgs.nixlore.dev> <56164.patch.4afe7f0a2d4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56164#discussion_r259321407
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/shab/default.nix b/pkgs/tools/text/shab/default.nix
> @@ -0,0 +1,74 @@
> [...]
> +    passthru = {
> +      inherit render renderText;
> +    };
> +
> +    meta = with lib; {
> +      description = "the bash templating language";
> +      homepage = https://github.com/zimbatm/shab;
> +      licenses = licenses.unlicense;

```suggestion
      license = licenses.unlicense;
```
