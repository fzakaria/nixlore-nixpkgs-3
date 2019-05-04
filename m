From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redeclipse: init at 1.6.0
Date: Sat, 04 May 2019 23:14:35 +0000
Message-ID: <60952.rc280998171@nixpkgs.nixlore.dev>
In-Reply-To: <60952.patch.c9ef9499a47d@nixpkgs.nixlore.dev>
References: <60952@nixpkgs.nixlore.dev> <60952.patch.c9ef9499a47d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60952#discussion_r280998171
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/redeclipse/default.nix b/pkgs/games/redeclipse/default.nix
> @@ -0,0 +1,110 @@
> [...]
> +    description = "A first person arena shooter, featuring parkour, impulse boosts, and more.";
> +    longDescription = ''
> +      Red Eclipse is a fun-filled new take on the first person arena shooter,
> +      featuring parkour, impulse boosts, and more. The development is geared
> +      toward balanced gameplay, with a general theme of agility in a variety of
> +      environments.
> +    '';
> +    homepage = http://www.redeclipse.net;

```suggestion
    homepage = "https://www.redeclipse.net/";
```
