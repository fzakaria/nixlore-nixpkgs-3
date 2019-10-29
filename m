From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] melonDS: init at 0.8.3
Date: Tue, 29 Oct 2019 03:57:37 +0000
Message-ID: <72209.rc339885408@nixpkgs.nixlore.dev>
In-Reply-To: <72209.rc339874632@nixpkgs.nixlore.dev>
References: <72209@nixpkgs.nixlore.dev> <72209.rc339874632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72209#discussion_r339885408
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/melonDS/default.nix b/pkgs/misc/emulators/melonDS/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +stdenv.mkDerivation {
> +  pname = "melonDS";
> +  version = "0.8.3";
> +
> +  src = fetchFromGitHub {
> +    owner = "Arisotura";
> +    repo = "melonDS";

Done in my new squashed version
