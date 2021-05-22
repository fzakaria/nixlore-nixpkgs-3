From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quadrafuzz: init at 0.1.1
Date: Sat, 22 May 2021 04:22:27 +0000
Message-ID: <74046.rc637351731@nixpkgs.nixlore.dev>
In-Reply-To: <74046.rc550360175@nixpkgs.nixlore.dev>
References: <74046@nixpkgs.nixlore.dev> <74046.rc550360175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74046#discussion_r637351731
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/quadrafuzz/default.nix b/pkgs/applications/audio/quadrafuzz/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "quadrafuzz";
> +  version = "unstable-17-10-2019";
> +
> +  src = fetchFromGitHub {
> +    owner = "jpcima";
> +    repo = pname;
> +    rev = "a7cc7cba0bef09da9e6443e8967366650a372c37";

@jpcima What's your take on this, latest commit or release?
