From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustc: add QA documentation
Date: Tue, 12 Nov 2019 16:35:37 +0000
Message-ID: <73296.rc345313641@nixpkgs.nixlore.dev>
In-Reply-To: <73296.rc345307491@nixpkgs.nixlore.dev>
References: <73296@nixpkgs.nixlore.dev> <73296.rc345307491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73296#discussion_r345313641
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/rust/1_39_0.nix b/pkgs/development/compilers/rust/1_39_0.nix
> @@ -1,3 +1,8 @@
> +# After updating check ...
> +# 1. if rustc can produce rust binaries on x86_64-linux, aarch64-linux and x86_64-darwin:
> +#    i.e. nix build -f . fd or @GrahamcOfBorg build fd on github

`fd` is just a simple rust example that should build on all platforms.
