From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DCMTK: init at 3.6.4
Date: Sat, 26 Oct 2019 10:53:00 +0000
Message-ID: <71991.rc339295855@nixpkgs.nixlore.dev>
In-Reply-To: <71991.patch.905245b32ce8@nixpkgs.nixlore.dev>
References: <71991@nixpkgs.nixlore.dev> <71991.patch.905245b32ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71991#discussion_r339295855
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/medicine/dcmtk/default.nix b/pkgs/applications/science/medicine/dcmtk/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +    longDescription = ''
> +      DCMTK is a collection of libraries and applications implementing large parts of the DICOM standard.
> +      It includes software for examining, constructing and converting DICOM image files, handling offline media,
> +      sending and receiving images over a network connection, as well as demonstrative image storage and worklist servers.
> +      DCMTK is is written in a mixture of ANSI C and C++.
> +      It comes in complete source code and is made available as "open source" software.
> +    '';
> +    homepage = "https://dicom.offis.de/";

https://dicom.offis.de/ points to the DICOM website. DCMTK is only a part of it.

```suggestion
    homepage = "https://dicom.offis.de/dcmtk";
```
