From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Update: easyjson, quicktemplate, statik, qtchan, vlang
Date: Thu, 22 Aug 2019 18:07:13 +0000
Message-ID: <67236.rc316815595@nixpkgs.nixlore.dev>
In-Reply-To: <67236.patch.5b946d8e838a@nixpkgs.nixlore.dev>
References: <67236@nixpkgs.nixlore.dev> <67236.patch.5b946d8e838a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67236#discussion_r316815595
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/easyjson/default.nix b/pkgs/development/tools/easyjson/default.nix
> @@ -2,15 +2,15 @@
>  
>  buildGoPackage rec {
>    name = "easyjson-unstable-${version}";
> -  version = "2019-02-21";
> +  version = "2019-06-26";

```suggestion
  version = "unstable-2019-06-26";
```
