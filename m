From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] add various elementary thirdparty applications
Date: Sat, 08 Sep 2018 14:47:56 +0000
Message-ID: <46365.rc216132322@nixpkgs.nixlore.dev>
In-Reply-To: <46365.patch.805dd4534d5f@nixpkgs.nixlore.dev>
References: <46365@nixpkgs.nixlore.dev> <46365.patch.805dd4534d5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46365#discussion_r216132322
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/vocal/default.nix b/pkgs/applications/audio/vocal/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +    owner = "needle-and-thread";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "09cm4azyaa9fmfymygf25gf0klpm5p04k6bc1i90jhw0f1im8sgl";
> +  };
> +
> +  nativeBuildInputs = [
> +    cmake

Building with `ninja` is preferred to default `gnumake`.
