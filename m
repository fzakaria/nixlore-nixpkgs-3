From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catcli: init at 0.5.13
Date: Thu, 02 Apr 2020 09:42:39 +0000
Message-ID: <84078.rc402184620@nixpkgs.nixlore.dev>
In-Reply-To: <84078.patch.aa84e476da8d@nixpkgs.nixlore.dev>
References: <84078@nixpkgs.nixlore.dev> <84078.patch.aa84e476da8d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84078#discussion_r402184620
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/catcli/default.nix b/pkgs/tools/filesystems/catcli/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +, docopt, anytree 
> +}:
> +
> +buildPythonApplication rec {
> +
> +  pname = "catcli";
> +  version = "v0.5.13";
> +

you've got some trailing whitespace here
```suggestion
, docopt, anytree
}:

buildPythonApplication rec {

  pname = "catcli";
  version = "v0.5.13";

```
