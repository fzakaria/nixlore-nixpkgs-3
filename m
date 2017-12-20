From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ibus: 1.5.16 -> 1.5.17, fix
Date: Wed, 20 Dec 2017 23:28:39 +0000
Message-ID: <31094.r84929406@nixpkgs.nixlore.dev>
In-Reply-To: <31094@nixpkgs.nixlore.dev>
References: <31094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31094#pullrequestreview-84929406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-linux

```
libtool: warning: relinking 'im-inuktitut.la'
libtool: install: (cd /tmp/nix-build-gtk+3-3.22.26.drv-0/gtk+-3.22.26/modules/input; /nix/store/65l6hr8snf4v823f974k97jc65i7bhvf-bash-4.4-p12/bin/bash "/tmp/nix-build-gtk+3-3.22.26.drv-0/gtk+-3.22.26/libtool"  --silent --tag CC --mode=relink gcc -g -O2 -Wall -rpath /nix/store/32w8kdpy6ykj23q95vkdv50zxxiclv6g-gtk+3-3.22.26/lib/gtk-3.0/3.0.0/immodules -avoid-version -module -o im-inuktitut.la -rpath /nix/store/32w8kdpy6ykj23q95vkdv50zxxiclv6g-gtk+3-3.22.26/lib/gtk-3.0/3.0.0/immodules iminuktitut.lo ../../gtk/libgtk-3.la -L/nix/store/ciz98qjymi65iaq535nylgi36mx9m6jl-glib-2.54.2/lib -L/nix/store/vgxcfqdr0bg7208lx1zvqgk1552aj2jw-libxkbcommon-0.7.2/lib -L/nix/store/5xa736rky9qh6f7q6bmrifi3dv69frkc-epoxy-1.3.1/lib -L/nix/store/xsc1vqqs5d72f1pjfds5sdf6qzjgqj7b-cairo-1.14.10/lib -L/nix/store/93n4kksb0bkmx8j980pg1yxin4xfmzdn-fontconfig-2.12.1-lib/lib -L/nix/store/gxyg8jmcfw3khyj1qi1sha15ysd8yvig-freetype-2.7.1/lib -L/nix/store/x4cqrnzcvcc1lqvz41cp0dxqbnvsmhfk-libX11-1.6.5/lib -L/nix/store/bwrmg4vx7734hzyg41raaix5w12jnbzc-mesa-noglu-17.2.7/lib -L/nix/store/ihc09b12dnl7a596shvanrw34bvnkgkm-libXdamage-1.1.4/lib -L/nix/store/8jhjp4v16arm59cww1s9aha6hbjz7cwr-libXfixes-5.0.2/lib -L/nix/store/n0ng6gd5rcv5yz9w9rpdhpcwpnbmgq0s-pango-1.40.14/lib -L/nix/store/3z0rrpdfsiha2qjrhcbw0y3di0cv9nkz-gdk-pixbuf-2.36.7/lib -L/nix/store/djnbk5pmnb0zj8h2hxlmkyz4z5dck5gl-atk-2.26.1/lib -L/nix/store/vhhpp8hq48w7d1m8sdzhnzw1wyrn14zj-at-spi2-atk-2.26.1/lib -L/nix/store/mk0bgbf7y6ixygmr7yrkr0287bijmhdp-libXcomposite-0.4.4/lib -L/nix/store/jkgrv5ga89j8z4wfh9c3qk5xm01qzcby-libXi-1.7.9/lib -L/nix/store/8y125i89fkkx7x84fdgx2ad1cf3my4ml-wayland-1.14.0/lib -lpangocairo-1.0 -lX11 -lXi -lXcomposite -lXdamage -lXfixes -lcairo-gobject -lcairo -lgdk_pixbuf-2.0 -latk-1.0 -latk-bridge-2.0 -lxkbcommon -lwayland-cursor -lwayland-egl -lwayland-client -lepoxy -lpangoft2-1.0 -lpango-1.0 -lfontconfig -lfreetype -lgio-2.0 -lgobject-2.0 -lglib-2.0 -lm )
libtool: install: /nix/store/hw5a3mifkrzd8y0pxs7nzzr4yscg08mw-coreutils-8.28/bin/install -c .libs/im-inuktitut.soT /nix/store/32w8kdpy6ykj23q95vkdv50zxxiclv6g-gtk+3-3.22.26/lib/gtk-3.0/3.0.0/immodules/im-inuktitut.so
libtool: install: /nix/store/hw5a3mifkrzd8y0pxs7nzzr4yscg08mw-coreutils-8.28/bin/install -c .libs/im-inuktitut.lai /nix/store/32w8kdpy6ykj23q95vkdv50zxxiclv6g-gtk+3-3.22.26/lib/gtk-3.0/3.0.0/immodules/im-inuktitut.la
libtool: warning: relinking 'im-ipa.la'
libtool: install: (cd /tmp/nix-build-gtk+3-3.22.26.drv-0/gtk+-3.22.26/modules/input; /nix/store/65l6hr8snf4v823f974k97jc65i7bhvf-bash-4.4-p12/bin/bash "/tmp/nix-build-gtk+3-3.22.26.drv-0/gtk+-3.22.26/libtool"  --silent --tag CC --mode=relink gcc -g -O2 -Wall -rpath /nix/store/32w8kdpy6ykj23q95vkdv50zxxiclv6g-gtk+3-3.22.26/lib/gtk-3.0/3.0.0/immodules -avoid-version -module -o im-ipa.la -rpath /nix/store/32w8kdpy6ykj23q95vkdv50zxxiclv6g-gtk+3-3.22.26/lib/gtk-3.0/3.0.0/immodules imipa.lo ../../gtk/libgtk-3.la -L/nix/store/ciz98qjymi65iaq535nylgi36mx9m6jl-glib-2.54.2/lib -L/nix/store/vgxcfqdr0bg7208lx1zvqgk1552aj2jw-libxkbcommon-0.7.2/lib -L/nix/store/5xa736rky9qh6f7q6bmrifi3dv69frkc-epoxy-1.3.1/lib -L/nix/store/xsc1vqqs5d72f1pjfds5sdf6qzjgqj7b-cairo-1.14.10/lib -L/nix/store/93n4kksb0bkmx8j980pg1yxin4xfmzdn-fontconfig-2.12.1-lib/lib -L/nix/store/gxyg8jmcfw3khyj1qi1sha15ysd8yvig-freetype-2.7.1/lib -L/nix/store/x4cqrnzcvcc1lqvz41cp0dxqbnvsmhfk-libX11-1.6.5/lib -L/nix/store/bwrmg4vx7734hzyg41raaix5w12jnbzc-mesa-noglu-17.2.7/lib -L/nix/store/ihc09b12dnl7a596shvanrw34bvnkgkm-libXdamage-1.1.4/lib -L/nix/store/8jhjp4v16arm59cww1s9aha6hbjz7cwr-libXfixes-5.0.2/lib -L/nix/store/n0ng6gd5rcv5yz9w9rpdhpcwpnbmgq0s-pango-1.40.14/lib -L/nix/store/3z0rrpdfsiha2qjrhcbw0y3di0cv9nkz-gdk-pixbuf-2.36.7/lib -L/nix/store/djnbk5pmnb0zj8h2hxlmkyz4z5dck5gl-atk-2.26.1/lib -L/nix/store/vhhpp8hq48w7d1m8sdzhnzw1wyrn14zj-at-spi2-atk-2.26.1/lib -L/nix/store/mk0bgbf7y6ixygmr7yrkr0287bijmhdp-libXcomposite-0.4.4/lib -L/nix/store/jkgrv5ga89j8z4wfh9c3qk5xm01qzcby-libXi-1.7.9/lib -L/nix/store/8y125i89fkkx7x84fdgx2ad1cf3my4ml-wayland-1.14.0/lib -lpangocairo-1.0 -lX11 -lXi -lXcomposite -lXdamage -lXfixes -lcairo-gobject -lcairo -lgdk_pixbuf-2.0 -latk-1.0 -latk-bridge-2.0 -lxkbcommon -lwayland-cursor -lwayland-egl -lwayland-client -lepoxy -lpangoft2-1.0 -lpango-1.0 -lfontconfig -lfreetype -lgio-2.0 -lgobject-2.0 -lglib-2.0 -lm )
building of ‘/nix/store/2ggnk3akh30z0bml1x0g0fsh5qwibazq-gtk+3-3.22.26.drv’ timed out after 3600 seconds
cannot build derivation ‘/nix/store/ps9klyxg26w95y3ap06jqc1bgvvvqydv-hook.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/3pp9lwaai9x8hk2lpbz8v416z1nwimmn-ibus-1.5.17.drv’: 2 dependencies couldn't be built
error: build of ‘/nix/store/3pp9lwaai9x8hk2lpbz8v416z1nwimmn-ibus-1.5.17.drv’ failed
```
