From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DCMTK: init at 3.6.4
Date: Fri, 25 Oct 2019 20:57:20 +0000
Message-ID: <71991.rc339236421@nixpkgs.nixlore.dev>
In-Reply-To: <71991.patch.905245b32ce8@nixpkgs.nixlore.dev>
References: <71991@nixpkgs.nixlore.dev> <71991.patch.905245b32ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71991#discussion_r339236421
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/medicine/dcmtk/default.nix b/pkgs/applications/science/medicine/dcmtk/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +      rev = "1967b13134308f311e6a827e616958c6a4da5bc9";
> +      sha256 = "0fbx35zax8n4gayaac5bankqwzg2y2adggykbbf8lpd773jfxsp6";
> +  };
> +
> +  buildInputs = [ cmake libpng zlib libtiff libxml2 openssl libiconv ];
> +
> +  meta = {
> +    description = "DICOM Toolkit";

not really descriptive, maybe take from the long description.
```suggestion
    description = "Collection of libraries and applications implementing large parts of the DICOM standard";
```
