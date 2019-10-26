From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] DCMTK: init at 3.6.4
Date: Sat, 26 Oct 2019 10:50:27 +0000
Message-ID: <71991.rc339295791@nixpkgs.nixlore.dev>
In-Reply-To: <71991.patch.905245b32ce8@nixpkgs.nixlore.dev>
References: <71991@nixpkgs.nixlore.dev> <71991.patch.905245b32ce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71991#discussion_r339295791
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/medicine/dcmtk/default.nix b/pkgs/applications/science/medicine/dcmtk/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "dcmtk";
> +  version = "3.6.4";
> +  src = fetchFromGitHub {
> +      owner = "DCMTK";
> +      repo = pname;
> +      rev = "DCMTK-${version}";
> +      sha256 = "0fbx35zax8n4gayaac5bankqwzg2y2adggykbbf8lpd773jfxsp6";

Indentation is too big. (Should be 2 spaces less.)
