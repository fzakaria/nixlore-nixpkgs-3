From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-make: init at 0.17.1
Date: Thu, 11 Apr 2019 12:33:06 +0000
Message-ID: <59302.rc274398969@nixpkgs.nixlore.dev>
In-Reply-To: <59302.patch.ed4168a19b3d@nixpkgs.nixlore.dev>
References: <59302@nixpkgs.nixlore.dev> <59302.patch.ed4168a19b3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59302#discussion_r274398969
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-make/default.nix b/pkgs/development/tools/rust/cargo-make/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  # test result: FAILED. 589 passed; 33 failed; 0 ignored; 0 measured; 0 filtered out
> +  doCheck = false;
> +
> +  meta = with stdenv.lib; {
> +    description = "A Rust task runner and build tool";
> +    homepage = https://github.com/sagiegurari/cargo-make;
> +    license = with licenses; [ asl20 ];

`license` is not a list.
