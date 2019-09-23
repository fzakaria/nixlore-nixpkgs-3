From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meli: init at pre-alpha-0.3.2
Date: Mon, 23 Sep 2019 10:25:45 +0000
Message-ID: <69169.rc327042451@nixpkgs.nixlore.dev>
In-Reply-To: <69169.rc326911600@nixpkgs.nixlore.dev>
References: <69169@nixpkgs.nixlore.dev> <69169.rc326911600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69169#discussion_r327042451
X-GitHub-Login: 0x4A6F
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

Updated.
