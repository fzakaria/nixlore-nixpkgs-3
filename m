From: "imnotpoz" <imnotpoz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nightcap: init at 0.7.0
Date: Thu, 03 Dec 2026 18:13:26 +0000
Message-ID: <595036.rc4789296434@nixpkgs.nixlore.dev>
In-Reply-To: <595036.patch.964973d81b01@nixpkgs.nixlore.dev>
References: <595036@nixpkgs.nixlore.dev> <595036.patch.964973d81b01@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595036#discussion_r4789296434
X-GitHub-Login: imnotpoz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261203181326.pDEyfQPMDlZm-1fZgZKSCOYyF8i6Pxs2Izr2kJfcGNg@z>

> diff --git a/pkgs/by-name/ni/nightcap/package.nix b/pkgs/by-name/ni/nightcap/package.nix
> @@ -0,0 +1,129 @@
> [...]
> +  nativeBuildInputs = [
> +    cmake
> +    git
> +    lld
> +    ninja
> +    pkg-config
> +    vulkan-headers
> +    makeWrapper

`makeBinaryWrapper` is usually preferred
