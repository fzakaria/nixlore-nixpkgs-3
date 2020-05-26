From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] bppsuite: init at 2.4.1
Date: Tue, 26 May 2020 00:25:30 +0000
Message-ID: <82180.rc430104211@nixpkgs.nixlore.dev>
In-Reply-To: <82180.patch.45cd7beeb22f@nixpkgs.nixlore.dev>
References: <82180@nixpkgs.nixlore.dev> <82180.patch.45cd7beeb22f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82180#discussion_r430104211
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/bppsuite/default.nix b/pkgs/applications/science/biology/bppsuite/default.nix
> @@ -0,0 +1,18 @@
> +{ stdenv, fetchFromGitHub, cmake, bpp-core, bpp-seq, bpp-phyl, bpp-popgen }:
> +
> +stdenv.mkDerivation rec {
> +  pname    = "bppsuite";

```suggestion
  pname = "bppsuite";
```
