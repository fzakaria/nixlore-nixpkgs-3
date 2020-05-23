From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] command-not-found: rewrite in Rust
Date: Sat, 23 May 2020 09:43:17 +0000
Message-ID: <88517.rc429531713@nixpkgs.nixlore.dev>
In-Reply-To: <88517.patch.edaece2d26be@nixpkgs.nixlore.dev>
References: <88517@nixpkgs.nixlore.dev> <88517.patch.edaece2d26be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88517#discussion_r429531713
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/command-not-found/rust/Cargo.toml b/nixos/modules/programs/command-not-found/rust/Cargo.toml
> @@ -0,0 +1,12 @@
> [...]
> +name = "command-not-found"
> +version = "0.1.0"
> +edition = "2018"
> +
> +# See more keys and their definitions at https://doc.rust-lang.org/cargo/reference/manifest.html
> +
> +[dependencies]
> +rusqlite = "0.20.*"

Is there a reason to use `0.20`, instead of the current `0.23.1`?
