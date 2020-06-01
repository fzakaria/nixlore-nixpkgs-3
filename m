From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add keysmith
Date: Mon, 01 Jun 2020 11:25:38 +0000
Message-ID: <88614.rc433180359@nixpkgs.nixlore.dev>
In-Reply-To: <88614.patch.ab190020439c@nixpkgs.nixlore.dev>
References: <88614@nixpkgs.nixlore.dev> <88614.patch.ab190020439c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88614#discussion_r433180359
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/keysmith/default.nix b/pkgs/tools/security/keysmith/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  nativeBuildInputs = [ cmake extra-cmake-modules ];
> +
> +  buildInputs = [ oathToolkit kirigami2 qtquickcontrols2 qtbase ];
> +
> +  meta = {
> +    description = "OTP client for Plasma Mobile and Desktop.";

This shouldn't have a period at the end, as the [contributing guidelines](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md) state.
