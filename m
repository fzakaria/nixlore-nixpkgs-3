From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DCMTK: init at 3.6.4
Date: Fri, 25 Oct 2019 20:57:59 +0000
Message-ID: <71991.rc339236633@nixpkgs.nixlore.dev>
In-Reply-To: <71991.patch.905245b32ce8@nixpkgs.nixlore.dev>
References: <71991@nixpkgs.nixlore.dev> <71991.patch.905245b32ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71991#discussion_r339236633
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/medicine/dcmtk/default.nix b/pkgs/applications/science/medicine/dcmtk/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  buildInputs = [ cmake libpng zlib libtiff libxml2 openssl libiconv ];
> +
> +  meta = {
> +    description = "DICOM Toolkit";
> +    longDescription = ''
> +      DCMTK is a collection of libraries and applications implementing large parts of the DICOM standard.
> +      It includes software for examining, constructing and converting DICOM image files, handling offline media, sending and receiving images over a network connection, as well as demonstrative image storage and worklist servers.

this line is too long
```suggestion
      It includes software for examining, constructing and converting DICOM image files, handling offline media, 
      sending and receiving images over a network connection, as well as demonstrative image storage and worklist servers.
```
