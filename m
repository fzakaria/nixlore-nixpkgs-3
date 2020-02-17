From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3ipc: 1.6.0 -> 2.1.1
Date: Mon, 17 Feb 2020 02:55:41 +0000
Message-ID: <78783.rc379967357@nixpkgs.nixlore.dev>
In-Reply-To: <78783.patch.0e0ea456a527@nixpkgs.nixlore.dev>
References: <78783@nixpkgs.nixlore.dev> <78783.patch.0e0ea456a527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78783#discussion_r379967357
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
> @@ -1,24 +1,33 @@
> [...]
> +  version = "2.0.1";
>  
>    src = fetchFromGitHub {
>      owner  = "acrisci";
>      repo   = "i3ipc-python";
>      rev    = "v${version}";
> -    sha256 = "0sb525wvwcnikjaqzha94xr97r1gjys30csmaj17swlxgyczxvq5";
> +    sha256 = "10zpbiw1gcndn439g1vxcdkxllwp02qcmaal4w7hi2rzgaw1xkdk";

```
hash mismatch in fixed-output derivation '/nix/store/fjy3h88svwcspsx72fg0hv8mjiphzk89-source':
  wanted: sha256:10zpbiw1gcndn439g1vxcdkxllwp02qcmaal4w7hi2rzgaw1xkdk
  got:    sha256:0cbjck147g03slavd9mi1126vk713p4ar6wxd754nnbk3w0wsgcl
```
```suggestion
    sha256 = "0cbjck147g03slavd9mi1126vk713p4ar6wxd754nnbk3w0wsgcl";
```
