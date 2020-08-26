From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-flash: init at 0.8.0
Date: Wed, 26 Aug 2020 18:47:32 +0000
Message-ID: <86221.rc477512969@nixpkgs.nixlore.dev>
In-Reply-To: <86221.rc419093956@nixpkgs.nixlore.dev>
References: <86221@nixpkgs.nixlore.dev> <86221.rc419093956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86221#discussion_r477512969
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/rust/cargo-flash/default.nix b/pkgs/development/tools/rust/cargo-flash/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  cargoSha256 = "0fpcglng00vfx5643y2dcjik29vl2rz9vv8dx67gnpbkdrhpfxcx";
> +
> +  nativeBuildInputs = [ pkg-config rustfmt ];
> +  buildInputs = [ libusb1.dev ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A cargo subcommand to flash ELF binaries onto ARM chips";
> +    homepage = "https://github.com/probe-rs/" + pname;

said yes, didn't do it :P
