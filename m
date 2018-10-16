From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Sasview: unstable -> 4.2.0
Date: Tue, 16 Oct 2018 15:14:48 +0000
Message-ID: <48565.rc225585462@nixpkgs.nixlore.dev>
In-Reply-To: <48565.patch.6be90bf8d7fb@nixpkgs.nixlore.dev>
References: <48565@nixpkgs.nixlore.dev> <48565.patch.6be90bf8d7fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48565#discussion_r225585462
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/sasview/default.nix b/pkgs/applications/science/misc/sasview/default.nix
> @@ -17,7 +17,7 @@ in
>  
>  python.pkgs.buildPythonApplication rec {
>    pname = "sasview";
> -  version = "unstable-2018-05-05";
> +  version = "v4.2.0";

```
version = "4.2.0";
```
