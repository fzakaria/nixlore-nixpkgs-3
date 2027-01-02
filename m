From: "xanderio" <xanderio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nu-plugin-file: init at 0.28.0
Date: Sat, 02 Jan 2027 15:30:32 +0000
Message-ID: <500263.rc5123044585@nixpkgs.nixlore.dev>
In-Reply-To: <500263.patch.9e86e2718ae5@nixpkgs.nixlore.dev>
References: <500263@nixpkgs.nixlore.dev> <500263.patch.9e86e2718ae5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500263#discussion_r5123044585
X-GitHub-Login: xanderio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/nu/nushell/plugins/file/package.nix b/pkgs/by-name/nu/nushell/plugins/file/package.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "0.28.0";
> +  strictDeps = true;
> +  __structuredAttrs = true;
> +
> +  src = fetchFromGitHub {
> +    owner = "fdncred";
> +    repo = "nu_plugin_file";
> +    rev = "cdb9f6de0ef32949d5e7f2945c4b2fd3f2f1a8b3";

```suggestion
    tag = "v${finalAttrs.version}";
```
