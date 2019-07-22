From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klystrack: init at 1.7.6
Date: Mon, 22 Jul 2019 13:06:15 +0000
Message-ID: <65236.rc305834268@nixpkgs.nixlore.dev>
In-Reply-To: <65236.patch.88f163ef9aa5@nixpkgs.nixlore.dev>
References: <65236@nixpkgs.nixlore.dev> <65236.patch.88f163ef9aa5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65236#discussion_r305834268
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/klystrack/default.nix b/pkgs/applications/audio/klystrack/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    mkdir -p $out/lib/klystrack
> +    cp -R res $out/lib/klystrack
> +    cp -R key $out/lib/klystrack
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "A chiptune tracker";
> +    homepage = "https://kometbomb.github.io/klystrack/";

```suggestion
    homepage = "https://kometbomb.github.io/klystrack";
```
