From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndn-cpp: new pkg
Date: Sun, 21 Oct 2018 06:57:22 +0000
Message-ID: <48760.rc226850727@nixpkgs.nixlore.dev>
In-Reply-To: <48760.patch.38a036520b1b@nixpkgs.nixlore.dev>
References: <48760@nixpkgs.nixlore.dev> <48760.patch.38a036520b1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48760#discussion_r226850727
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/ndn-cpp/default.nix b/pkgs/development/libraries/ndn-cpp/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "0.15";
> +in
> +stdenv.mkDerivation {
> +  name = "ndn-cpp-${version}";
> +  src = fetchFromGitHub {
> +    owner = "named-data";
> +    repo = "ndn-cpp";
> +    rev = "497c3765bd7aff6534e450510757850c501ff4a2";

a tag is preferred
