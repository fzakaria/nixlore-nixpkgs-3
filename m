From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meli: init at pre-alpha-0.3.2
Date: Sun, 22 Sep 2019 17:30:07 +0000
Message-ID: <69169.rc326911600@nixpkgs.nixlore.dev>
In-Reply-To: <69169.patch.d1d00f1643a9@nixpkgs.nixlore.dev>
References: <69169@nixpkgs.nixlore.dev> <69169.patch.d1d00f1643a9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69169#discussion_r326911600
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/meli/default.nix b/pkgs/applications/networking/mailreaders/meli/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  version = "pre-alpha-0.3.0";
> +
> +  src = fetchgit {
> +    url = "https://git.meli.delivery/meli/meli.git";
> +    rev = "${version}";
> +    sha256 = "0slg9gz3800lxhfdqwlzqk3j9yi2yq7yl53dcyj6vhzk6kgz8lc2";
> +  };
> +  cargoPatches = [ ./cargo-lock.patch ];

An extra newline above this one would be nice for consistency
