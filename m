From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] Add licenses
Date: Wed, 17 Oct 2018 20:46:56 +0000
Message-ID: <48638.rc226088439@nixpkgs.nixlore.dev>
In-Reply-To: <48638.patch.06cb58fba77b@nixpkgs.nixlore.dev>
References: <48638@nixpkgs.nixlore.dev> <48638.patch.06cb58fba77b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48638#discussion_r226088439
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libgnome-keyring/default.nix b/pkgs/development/libraries/libgnome-keyring/default.nix
> @@ -16,5 +16,6 @@ stdenv.mkDerivation {
>  
>    meta = {
>      inherit (glib.meta) platforms maintainers;
> +    license = stdenv.lib.licenses.gpl2;

```suggestion
    license = stdenv.lib.licenses.lgpl2Plus;
```

for the lib [according to source files](https://github.com/GNOME/libgnome-keyring/tree/master/library)
