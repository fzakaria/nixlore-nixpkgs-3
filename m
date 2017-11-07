From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ac - init at 0.1.1
Date: Tue, 07 Nov 2017 09:23:26 +0000
Message-ID: <31342.rc149309563@nixpkgs.nixlore.dev>
In-Reply-To: <31342.patch.a2ff400f54fb@nixpkgs.nixlore.dev>
References: <31342@nixpkgs.nixlore.dev> <31342.patch.a2ff400f54fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31342#discussion_r149309563
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/ac/default.nix b/pkgs/tools/system/ac/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "ac-0.1.2";
> +
> +  src = fetchFromGitHub {
> +    owner = "vmchale";
> +    repo = "fastcat";
> +    rev = "5031c47631ea5a31d4eb8a584c8226a698453125";

Can you also tag this release on github, so we can use the version tag here instead of the commit.
