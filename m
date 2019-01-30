From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z-lua: init at 1.7.0
Date: Wed, 30 Jan 2019 08:17:05 +0000
Message-ID: <54343.rc252152046@nixpkgs.nixlore.dev>
In-Reply-To: <54343.patch.3a2d01cf0138@nixpkgs.nixlore.dev>
References: <54343@nixpkgs.nixlore.dev> <54343.patch.3a2d01cf0138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54343#discussion_r252152046
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/z-lua/default.nix b/pkgs/tools/misc/z-lua/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  installPhase = ''
> +    install -Dm755 z.lua $out/bin/z
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://github.com/skywind3000/z.lua;
> +    description = "jump around (lua implementation of z command for unix & windows)";

```suggestion
    description = "Jump around (lua implementation of z command for unix & windows)";
```
