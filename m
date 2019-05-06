From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-bloat: 0.6.2 -> 0.6.3
Date: Mon, 06 May 2019 11:50:51 +0000
Message-ID: <61042.rc281152941@nixpkgs.nixlore.dev>
In-Reply-To: <61042.patch.150bad7cbd81@nixpkgs.nixlore.dev>
References: <61042@nixpkgs.nixlore.dev> <61042.patch.150bad7cbd81@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61042#discussion_r281152941
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-bloat/cargo-lock.patch b/pkgs/development/tools/rust/cargo-bloat/cargo-lock.patch
> @@ -0,0 +1,19 @@
> [...]
> + name = "adler32"
> + version = "1.0.3"
> +@@ -41,7 +43,7 @@ source = "registry+https://github.com/rust-lang/crates.io-index"
> + 
> + [[package]]
> + name = "cargo-bloat"
> +-version = "0.6.2"
> ++version = "0.6.3"

would you mind reporting it upstream?
