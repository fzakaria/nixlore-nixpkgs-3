From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] fastflowlm: init at 1.0.16
Date: Mon, 18 May 2026 21:43:57 +0000
Message-ID: <513841.rc3262376984@nixpkgs.nixlore.dev>
In-Reply-To: <513841.patch.de5b1564c121@nixpkgs.nixlore.dev>
References: <513841@nixpkgs.nixlore.dev> <513841.patch.de5b1564c121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513841#discussion_r3262376984
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260518214357.wBsR8OR4r_U4kfudzOnKVU4nf0qJj_kje3s6ABBvWMg@z>

> diff --git a/pkgs/by-name/xr/xrt/package.nix b/pkgs/by-name/xr/xrt/package.nix
> @@ -0,0 +1,122 @@
> [...]
> +  rapidjson,
> +  protobuf,
> +  libsystemtap,
> +}:
> +
> +stdenv.mkDerivation (finalAttrs: {
> +  pname = "xrt";
> +  version = "2.21.75";

```suggestion
  version = "2.21.75";
  
  __structuredAttrs = true;
  strictDeps = true;
```
