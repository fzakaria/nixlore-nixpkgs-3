From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruamel: moved from bitbucket to sourceforge
Date: Tue, 18 Feb 2020 04:00:25 +0000
Message-ID: <80400.rc380444891@nixpkgs.nixlore.dev>
In-Reply-To: <80400.patch.7213dd9bbaf6@nixpkgs.nixlore.dev>
References: <80400@nixpkgs.nixlore.dev> <80400.patch.7213dd9bbaf6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80400#discussion_r380444891
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ruamel_yaml_clib/default.nix b/pkgs/development/python-modules/ruamel_yaml_clib/default.nix
> @@ -22,7 +21,7 @@ buildPythonPackage rec {
>  
>    meta = with stdenv.lib; {
>      description = "YAML parser/emitter that supports roundtrip preservation of comments, seq/map flow style, and map key order";
> -    homepage = https://bitbucket.org/ruamel/yaml;
> +    homepage = https://sourceforge.net/projects/ruamel-yaml-clib/;

```suggestion
    homepage = "https://sourceforge.net/projects/ruamel-yaml-clib/";
```
