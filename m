From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] v2ray: init at 4.21.3
Date: Sun, 24 Nov 2019 19:40:42 +0000
Message-ID: <66089.rc349942403@nixpkgs.nixlore.dev>
In-Reply-To: <66089.patch.899d38170cfe@nixpkgs.nixlore.dev>
References: <66089@nixpkgs.nixlore.dev> <66089.patch.899d38170cfe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66089#discussion_r349942403
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/v2ray.nix b/nixos/modules/services/networking/v2ray.nix
> @@ -0,0 +1,81 @@
> [...]
> +      configFile = mkOption {
> +        type = types.nullOr types.str;
> +        default = null;
> +        example = "/etc/v2ray/config.json";
> +        description = ''
> +          The absolute path to the configuration file.
> +
> +          Either `configFile` or `config` must be specified.

```suggestion
          Either <literal>configFile</literal> or <literal>config</literal> must be specified.
```
