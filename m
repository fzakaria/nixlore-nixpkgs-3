From: "killercup" <killercup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-flamegraph: init at 0.1.13
Date: Sat, 13 Jul 2019 16:28:30 +0000
Message-ID: <64567.rc303210928@nixpkgs.nixlore.dev>
In-Reply-To: <64567.rc303210269@nixpkgs.nixlore.dev>
References: <64567@nixpkgs.nixlore.dev> <64567.rc303210269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64567#discussion_r303210928
X-GitHub-Login: killercup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cargo-flamegraph/default.nix b/pkgs/development/tools/cargo-flamegraph/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +rustPlatform.buildRustPackage rec {
> +  pname = "cargo-flamegraph";
> +  version = "0.1.13";
> +
> +  src = fetchFromGitHub {
> +    owner = "ferrous-systems";
> +    repo = "flamegraph";

The names differ -- `pname` is "cargo-flamegraph".
