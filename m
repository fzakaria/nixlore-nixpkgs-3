From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onefetch: init at 1.7.0
Date: Wed, 30 Oct 2019 04:01:14 +0000
Message-ID: <72254.rc340422787@nixpkgs.nixlore.dev>
In-Reply-To: <72254.patch.2a9b328cf9da@nixpkgs.nixlore.dev>
References: <72254@nixpkgs.nixlore.dev> <72254.patch.2a9b328cf9da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72254#discussion_r340422787
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/onefetch/default.nix b/pkgs/tools/misc/onefetch/default.nix
> @@ -0,0 +1,35 @@
> +{
> +    cargo
> +  , makeRustPlatform
> +  , fetchFromGitHub
> +  , lib
> +  , ...

not needed
```suggestion
```
