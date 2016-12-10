From: "uralbash" <uralbash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vscode: 1.6.1 -> 1.7.2
Date: Sat, 10 Dec 2016 07:13:23 +0000
Message-ID: <21033.rc91830629@nixpkgs.nixlore.dev>
In-Reply-To: <21033.patch.35fd4dfe2884@nixpkgs.nixlore.dev>
References: <21033@nixpkgs.nixlore.dev> <21033.patch.35fd4dfe2884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21033#discussion_r91830629
X-GitHub-Login: uralbash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/default.nix b/pkgs/applications/editors/vscode/default.nix
> @@ -2,20 +2,21 @@
> [...]
> -  rev = "9e4e44c19e393803e2b05fe2323cf4ed7e36880e";
> +  version = "1.7.2";
> +  rev = "7ba55c5860b152d999dda59393ca3ebeb1b5c85f";
>  
> -  sha256 = if stdenv.system == "i686-linux"    then "1aks84siflpjbd2s9y1f0vvvf3nas4f50cimjf25lijxzjxrlivy"
> -      else if stdenv.system == "x86_64-linux"  then "05kbi081ih64fadj4k74grkk9ca3wga6ybwgs5ld0bal4ilw1q6i"
> -      else if stdenv.system == "x86_64-darwin" then "00p2m8b0l3pkf5k74szw6kcql3j1fjnv3rwnhy24wfkg4b4ah2x9"
> +  sha256 = if stdenv.system == "i686-linux"    then "0cjjqs40f81h2j3n7sd2g0jj8gfji1kzhbdmdibk2dkr243bs87p"

Hash for 32bit Linux:
```bash
$ nix-prefetch-url https://az764295.vo.msecnd.net/stable/7ba55c5860b152d999dda59393ca3ebeb1b5c85f/code-
0n49c6m53vbmhvrb8q0lxqa77r7kivn4n542k8y62bii8hi19ixc
```
