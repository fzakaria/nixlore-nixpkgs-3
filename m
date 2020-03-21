From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/jitsi-meet: init
Date: Sat, 21 Mar 2020 13:15:11 +0000
Message-ID: <82920.rc395991768@nixpkgs.nixlore.dev>
In-Reply-To: <82920@nixpkgs.nixlore.dev>
References: <82920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82920#discussion_r395991768
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/jitsi-meet.nix b/nixos/modules/services/networking/jitsi-meet.nix
> @@ -0,0 +1,354 @@
> [...]
> +      description = ''
> +        Hostname of the Jitsi Meet instance.
> +      '';
> +    };
> +
> +    config = mkOption {
> +      type = attrs;
> +      default = {};

```suggestion
      default = {};
      example = {
        enableWelcomePage = true;
      };
```
