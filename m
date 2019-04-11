From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-make: init at 0.17.1
Date: Thu, 11 Apr 2019 12:34:53 +0000
Message-ID: <59302.rc274399627@nixpkgs.nixlore.dev>
In-Reply-To: <59302.patch.ed4168a19b3d@nixpkgs.nixlore.dev>
References: <59302@nixpkgs.nixlore.dev> <59302.patch.ed4168a19b3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59302#discussion_r274399627
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-make/default.nix b/pkgs/development/tools/rust/cargo-make/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sha256 = "1hsncyidzh41fmrb29f8n7k5ij28wh8b74j8wa1ikimsvzpqya6p";
> +  };
> +
> +  cargoSha256 = "18jmk6fk59qvxb34ia8vxww09p616a2c3nxs981sl65p84fvlgrp";
> +  cargoPatches = [ ./fix-build.patch ];
> +
> +  # test result: FAILED. 589 passed; 33 failed; 0 ignored; 0 measured; 0 filtered out
> +  doCheck = false;

Is there something you could do to make the failing tests succeed?
