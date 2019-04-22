From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] aws-xray-daemon-V3.0.0 | awx-xray-daemon: init at V3.0.0
Date: Mon, 22 Apr 2019 03:38:14 +0000
Message-ID: <53565.rc277199400@nixpkgs.nixlore.dev>
In-Reply-To: <53565.patch.44da7a16fe33@nixpkgs.nixlore.dev>
References: <53565@nixpkgs.nixlore.dev> <53565.patch.44da7a16fe33@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53565#discussion_r277199400
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/aws-xray-daemon/default.nix b/pkgs/tools/networking/aws-xray-daemon/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "V3.0.0";
> +
> +  goPackagePath = "github.com/aws/aws-xray-daemon";
> +  subPackages = [ "daemon" ];
> +
> +  src = fetchFromGitHub {
> +    owner = "aws";
> +    repo = "aws-xray-daemon";

```suggestion
    repo = pname;
```
