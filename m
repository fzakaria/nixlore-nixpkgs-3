From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update: easyjson, quicktemplate, statik, qtchan, vlang
Date: Thu, 22 Aug 2019 18:08:05 +0000
Message-ID: <67236.rc316815982@nixpkgs.nixlore.dev>
In-Reply-To: <67236.patch.82af5e4d512e@nixpkgs.nixlore.dev>
References: <67236@nixpkgs.nixlore.dev> <67236.patch.82af5e4d512e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67236#discussion_r316815982
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/statik/default.nix b/pkgs/development/tools/statik/default.nix
> @@ -2,15 +2,15 @@
>  
>  buildGoPackage rec {
>    name = "statik-unstable-${version}";
> -  version = "2018-11-28";
> +  version = "2019-07-31";

```suggestion
  version = "unstable-2019-07-31";
```
