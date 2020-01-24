From: "mkaito" <mkaito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: dont clobber src /w gen code
Date: Fri, 24 Jan 2020 14:24:54 +0000
Message-ID: <78414.rc370659037@nixpkgs.nixlore.dev>
In-Reply-To: <78414.rc370647303@nixpkgs.nixlore.dev>
References: <78414@nixpkgs.nixlore.dev> <78414.rc370647303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78414#discussion_r370659037
X-GitHub-Login: mkaito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/build-rust-crate/configure-crate.nix b/pkgs/build-support/rust/build-rust-crate/configure-crate.nix
> @@ -140,11 +140,8 @@ in ''
>  
>       set -e
>       if [[ -n "$(ls target/build/${crateName}.out)" ]]; then

Please make sure I didn't accidentally copy paste the wrong thing :smile:
