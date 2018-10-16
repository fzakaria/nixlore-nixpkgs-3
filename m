From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Sasview: unstable -> 4.2.0
Date: Tue, 16 Oct 2018 15:15:02 +0000
Message-ID: <48565.rc225585553@nixpkgs.nixlore.dev>
In-Reply-To: <48565.patch.6be90bf8d7fb@nixpkgs.nixlore.dev>
References: <48565@nixpkgs.nixlore.dev> <48565.patch.6be90bf8d7fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48565#discussion_r225585553
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/sasview/default.nix b/pkgs/applications/science/misc/sasview/default.nix
> @@ -60,8 +60,8 @@ python.pkgs.buildPythonApplication rec {
>    src = fetchFromGitHub {
>      owner = "SasView";
>      repo = "sasview";
> -    rev = "de431924d0ddf73cfb952df88bd6661181947019";
> -    sha256 = "01bk0i0g65yzyq16n1a61rgjna8rrc2i51x2ndf1z7khb1fl16vg";
> +    rev = "v4.2.0";

```
rev = "v${version}";
```
