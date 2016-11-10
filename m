From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] xcbuild: add wrapper
Date: Thu, 10 Nov 2016 13:43:52 +0000
Message-ID: <16540.rc87395544@nixpkgs.nixlore.dev>
In-Reply-To: <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
References: <16540@nixpkgs.nixlore.dev> <16540.patch.fc1f6f55ea6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16540#discussion_r87395544
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/xcbuild/platform.nix b/pkgs/development/tools/xcbuild/platform.nix
> @@ -0,0 +1,170 @@
> [...]
> +      Name = "Intel 64-bit";
> +    }
> +    {
> +      Identifier = "Standard_Including_64_bit";
> +      Type = "Architecture";
> +      Name = "Standard Architectures (including 64-bit)";
> +      RealArchitectures = [ "x86_64" ];
> +		  ArchitectureSetting = "ARCHS_STANDARD_INCLUDING_64_BIT";

Wonky indentation 😄
