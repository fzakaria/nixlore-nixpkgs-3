From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curaLulzbot: 15.02.1-1.03-5064 -> 3.6.18
Date: Sun, 04 Aug 2019 20:53:48 +0000
Message-ID: <61054.rc310403381@nixpkgs.nixlore.dev>
In-Reply-To: <61054.rc310341444@nixpkgs.nixlore.dev>
References: <61054@nixpkgs.nixlore.dev> <61054.rc310341444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61054#discussion_r310403381
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cura/lulzbot.nix b/pkgs/applications/misc/cura/lulzbot.nix
> @@ -1,58 +1,66 @@
> [...]
> +    url = https://code.alephobjects.com/diffusion/CBD/cura-binary-data.git;
> +    rev = "cdc046494bbfe1f65bfb34659a257eef9a0100a0";
> +    sha256 = "0v0s036gxdjiglas2yzw95alv60sw3pq5k1zrrhmw9mxr4irrblb";
> +  };
> +  curaengine = curaengineLulzbot;
> +  libarcus = python3Packages.libarcusLulzbot;
> +  uranium = python3Packages.uraniumLulzbot;
> +  libsavitar = python3Packages.libsavitarLulzbot;

@Mic92, is 784c69adfad9d5b1c1e29bbaf34e1a6127268f66 in line with your suggestion here?
