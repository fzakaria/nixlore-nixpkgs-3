From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Ubertooth package and module
Date: Tue, 02 Jun 2020 10:13:15 +0000
Message-ID: <87750.rc433768880@nixpkgs.nixlore.dev>
In-Reply-To: <87750.rc430266076@nixpkgs.nixlore.dev>
References: <87750@nixpkgs.nixlore.dev> <87750.rc430266076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87750#discussion_r433768880
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/radio/ubertooth/default.nix b/pkgs/applications/radio/ubertooth/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    rev = version;
> +    sha256 = "1da5fsjwc5szclq6h5wznvgwikd1qqv8gbmv38h0fpc12lwn85c4";
> +  };
> +
> +  sourceRoot = "source/host";
> +
> +  nativeBuildInputs = [ cmake pkgconfig ];
> +  buildInputs = [ bluez libbtbb libpcap libusb1 ];

@Mic92: What do you think about this changes? What do you think needs to be done to merge the PR?
