From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] catt: 0.10.3 -> 0.11.0
Date: Mon, 09 Mar 2020 02:11:11 +0000
Message-ID: <81707.rc389436280@nixpkgs.nixlore.dev>
In-Reply-To: <81707.patch.3994f07caaff@nixpkgs.nixlore.dev>
References: <81707@nixpkgs.nixlore.dev> <81707.patch.3994f07caaff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81707#discussion_r389436280
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/catt/default.nix b/pkgs/applications/video/catt/default.nix
> @@ -8,11 +8,11 @@
> [...]
>    pname = "catt";
> -  version = "0.10.3";
> +  version = "0.11.0";
>  
>    src = fetchPypi {
>      inherit pname version;
> -    sha256 = "08rjimcy9n7nvh4dz9693gjmkq6kaq5pq1nmjjsdrb7vb89yl53i";
> +    hash = "sha256:1vq1wg79b7855za6v6bsfgypm0v3b4wakap4rash45mhzbgjj0kq";

```suggestion
    sha256 = "1vq1wg79b7855za6v6bsfgypm0v3b4wakap4rash45mhzbgjj0kq";
```
