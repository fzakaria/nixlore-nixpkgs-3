From: "Synthetica9" <Synthetica9@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] betterlockscreen: init at 3.0.1
Date: Wed, 30 Jan 2019 22:09:57 +0000
Message-ID: <54966.rc252458596@nixpkgs.nixlore.dev>
In-Reply-To: <54966.patch.16a360099da9@nixpkgs.nixlore.dev>
References: <54966@nixpkgs.nixlore.dev> <54966.patch.16a360099da9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54966#discussion_r252458596
X-GitHub-Login: Synthetica9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/betterlockscreen/default.nix b/pkgs/misc/screensavers/betterlockscreen/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    repo = "betterlockscreen";
> +    rev = version;
> +    sha256 = "0jc8ifb69shmd0avx6vny4m1w5dfxkkf5vnm7qcrmc8yflb0s3z6";
> +  };
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  patches = [ (substituteAll {

The substituteAll shouldn't be needed
