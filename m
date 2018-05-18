From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim-gtk: init at 0.1.1
Date: Fri, 18 May 2018 06:39:32 +0000
Message-ID: <36109.c390109880@nixpkgs.nixlore.dev>
In-Reply-To: <36109@nixpkgs.nixlore.dev>
References: <36109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36109#issuecomment-390109880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36109&attempt_id=c51cce7d-09c9-47b9-8b0b-05ec0f14e50c)

Attempted: neovim-gtk

Partial log (click to expand)
```
To use vendored sources, add this to your .cargo/config for this project:

[source.crates-io]
replace-with = "vendored-sources"

[source.vendored-sources]
directory = "/private/tmp/nix-build-neovim-gtk-0.1.1-vendor.drv-0/source/vendor"
fixed-output derivation produced path '/nix/store/by3gk41yanbnrjzkk1ii4q2qgcbsxyi2-neovim-gtk-0.1.1-vendor' with sha256 hash '1yqlj885bk7zbmn9563p5qzcrpwwdydl0q12ir5mijfjhi0whyyr' instead of the expected hash '0zpdsq96xffdcgi4b9s5gj0v0j4riqp0frqwqv8d4sczhlp2yq31'
cannot build derivation '/nix/store/jpnpzznr6kn5ik99y03wr85m05yimifq-neovim-gtk-0.1.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jpnpzznr6kn5ik99y03wr85m05yimifq-neovim-gtk-0.1.1.drv' failed
```
