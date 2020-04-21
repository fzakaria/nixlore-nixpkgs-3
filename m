From: "xrelkd" <xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doona: init at unstable-2019-03-08
Date: Tue, 21 Apr 2020 00:02:55 +0000
Message-ID: <85639.rc411773434@nixpkgs.nixlore.dev>
In-Reply-To: <85639.patch.697fc857845b@nixpkgs.nixlore.dev>
References: <85639@nixpkgs.nixlore.dev> <85639.patch.697fc857845b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85639#discussion_r411773434
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/doona/default.nix b/pkgs/tools/security/doona/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    mkdir -p $out/bin
> +    cp -r ${src}/bedmod $out/bin/bedmod
> +    cp ${src}/doona.pl $out/bin/doona
> +    chmod +x $out/bin/doona
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/ wireghoul/doona";

```suggestion
    homepage = "https://github.com/wireghoul/doona";
```
