From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradio: init at 6.0.2
Date: Sat, 28 Oct 2017 11:10:43 +0000
Message-ID: <30813.rc147552060@nixpkgs.nixlore.dev>
In-Reply-To: <30813.patch.5ac01066f20c@nixpkgs.nixlore.dev>
References: <30813@nixpkgs.nixlore.dev> <30813.patch.5ac01066f20c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30813#discussion_r147552060
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/gradio/default.nix b/pkgs/applications/audio/gradio/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    sha256 = "05hg26yr7splgpkl8wjxcsdks9sm1is3hcnp7f5mjnp2ch0nn57s";
> +  };
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [
> +    meson
> +    ninja
> +    gcc

On linux, gcc will be part of the standard build environment.
