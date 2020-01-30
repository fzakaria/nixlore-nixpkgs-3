From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3ipc: 1.6.0 -> 2.1.1
Date: Thu, 30 Jan 2020 01:11:11 +0000
Message-ID: <78783.rc372715523@nixpkgs.nixlore.dev>
In-Reply-To: <78783.patch.0e0ea456a527@nixpkgs.nixlore.dev>
References: <78783@nixpkgs.nixlore.dev> <78783.patch.0e0ea456a527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78783#discussion_r372715523
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/i3ipc/default.nix b/pkgs/development/python-modules/i3ipc/default.nix
> @@ -5,13 +5,13 @@
> [...]
> +  version = "2.1.1";
>  
>    src = fetchFromGitHub {
>      owner  = "acrisci";
>      repo   = "i3ipc-python";
>      rev    = "v${version}";
> -    sha256 = "0sb525wvwcnikjaqzha94xr97r1gjys30csmaj17swlxgyczxvq5";
> +    sha256 = "0vnvi8wqm3mzcmc49mzb4327sv8kw33gdykrsdkpj5bj24xdk432";

```suggestion
    sha256 = "10zpbiw1gcndn439g1vxcdkxllwp02qcmaal4w7hi2rzgaw1xkdk";
```
```
hash mismatch in fixed-output derivation '/nix/store/dj2kvaib8d0zk3yc9k11gjiwlxwqksy6-source':
  wanted: sha256:0vnvi8wqm3mzcmc49mzb4327sv8kw33gdykrsdkpj5bj24xdk432
  got:    sha256:10zpbiw1gcndn439g1vxcdkxllwp02qcmaal4w7hi2rzgaw1xkdk
```
