From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-update: init at 1.5.2
Date: Sat, 19 May 2018 21:52:37 +0000
Message-ID: <40575.rc189445844@nixpkgs.nixlore.dev>
In-Reply-To: <40575@nixpkgs.nixlore.dev>
References: <40575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40575#discussion_r189445844
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default-crate-overrides.nix b/pkgs/build-support/rust/default-crate-overrides.nix
> @@ -19,8 +19,7 @@ in
>      crateBin = [ { name = "cargo-vendor"; path = "src/main.rs"; } ];
>    };
>    curl-sys = attrs: {
> -    buildInputs = [ pkgconfig zlib ];
> -    propagatedBuiltInputs = [ curl ];

Why was this changed? It might fix the darwin build.
