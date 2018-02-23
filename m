From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: install pkg_config files on darwin
Date: Fri, 23 Feb 2018 23:39:59 +0000
Message-ID: <35349.c368170901@nixpkgs.nixlore.dev>
In-Reply-To: <35349@nixpkgs.nixlore.dev>
References: <35349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35349#issuecomment-368170901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35349&attempt_id=be80d52a-05a8-420f-a90d-8abd330c374e)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/x6s44lqbpmkll7cf07kg98kqbhwcrkq2-gsettings-desktop-schemas-3.24.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/r9isd3k1yq8kkrs4097l31g0yyzmdr65-json-glib-1.4.2.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/asmi5kl9n6bqdh39s829qx739kh3pk51-pango-1.40.14.drv’: 3 dependencies couldn't be built
cannot build derivation ‘/nix/store/0zxxzdmvqq6kpdbvibhndd5smvaiwv6j-at-spi2-atk-2.26.1.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/56lk0wr6j9xh78h662qyqbdd9ppqz38s-graphviz-2.40.1.drv’: 2 dependencies couldn't be built
cannot build derivation ‘/nix/store/scp38fb7hf0417bswl23mlzipgrqx0zk-gtk+3-3.22.26.drv’: 9 dependencies couldn't be built
cannot build derivation ‘/nix/store/2fgpklamk8yayc8h3ajc0svgyhg856lc-vala-0.38.4.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/c6ksr7b59hcswx4c8ny019qnifj8909d-dconf-0.26.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/29g91ixwqm92y8sbrs8vm9ql41adp38b-qtbase-5.10.0.drv’: 4 dependencies couldn't be built
error: build of ‘/nix/store/29g91ixwqm92y8sbrs8vm9ql41adp38b-qtbase-5.10.0.drv’ failed
```
