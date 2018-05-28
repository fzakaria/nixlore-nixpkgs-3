From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] franz: gnome2 cleanup
Date: Mon, 28 May 2018 10:08:37 +0000
Message-ID: <41157.c392483284@nixpkgs.nixlore.dev>
In-Reply-To: <41157@nixpkgs.nixlore.dev>
References: <41157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41157#issuecomment-392483284
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41157&attempt_id=58face63-9feb-4460-bc92-52297b85e5f8)

Attempted: franz

Partial log (click to expand)
```
  libexpat.so.1 -> found: /nix/store/d4p76cb1xw128mfv98bi1vsy8vjjcd6r-expat-2.2.5/lib/libexpat.so.1
  libstdc++.so.6 -> found: /nix/store/j95rd24lc8755x0l04369g4qmw9gf2vc-gcc-7.3.0-lib/lib/libstdc++.so.6
setting RPATH to: /nix/store/9wxmbg01ia9725vz527z0ddninj5n4wx-systemd-238-lib/lib:/nix/store/8fl6svxf6805c6lkz3y8aibx0n6d3qfl-libnotify-0.7.7/lib:/nix/store/2la3hqisinjdhjvf9y1djbx4qmpx4vja-franz-4.0.4/opt/franz:/nix/store/p47zyk1668v9kvgxkfi7v7q67p61j7xw-gtk+-2.24.32/lib:/nix/store/p47zyk1668v9kvgxkfi7v7q67p61j7xw-gtk+-2.24.32/lib:/nix/store/pgs999gzn9ps48pqlxlv3sj6qr8rj3aw-atk-2.28.1/lib:/nix/store/dz0p1m05d956swc5h255ghnpl5cf312f-glib-2.56.0/lib:/nix/store/mc36bmidi29rpkcymngnb8783gmpfzzb-pango-1.40.14/lib:/nix/store/qlh261gm96936169qnx7d40ym3y9s4pl-gdk-pixbuf-2.36.12/lib:/nix/store/w7hj6wl9ay2ddsskd40zkffkaxyqk2xa-cairo-1.15.10/lib:/nix/store/mc36bmidi29rpkcymngnb8783gmpfzzb-pango-1.40.14/lib:/nix/store/i588rnm4gf7c7mvdsb3bwcwhb1srx3lq-freetype-2.9/lib:/nix/store/didij4a2jd4gkl92mg9pizr93innpggm-fontconfig-2.12.6-lib/lib:/nix/store/dz0p1m05d956swc5h255ghnpl5cf312f-glib-2.56.0/lib:/nix/store/3l48m6cxyxrikp6c326k2s1lds096f66-dbus-1.12.8-lib/lib:/nix/store/g5hc1qxgyz2g99d9rk534gaiwqcv7cj1-libXi-1.7.9/lib:/nix/store/fvd273bd3sji8vi2fh08ws5ffar4pfwd-libXcursor-1.1.15/lib:/nix/store/jab07gb38kvwffldqvckwrnbwv9sjv70-libXdamage-1.1.4/lib:/nix/store/hzis78b5hq5sdwsg8nb4pz8qn8ix6fjz-libXrandr-1.5.1/lib:/nix/store/01alv728jfb6i60p6966kv837ly0g08l-libXcomposite-0.4.4/lib:/nix/store/v3c5rz6dcf64rjdrz33h1pkqi19ynkki-libXext-1.3.3/lib:/nix/store/ljkkrhr0gb4fl039hvhfc5jcir9pyykc-libXfixes-5.0.3/lib:/nix/store/n6zyp8ygf3slcbwsa9jnblyh6rb3v31i-libXrender-0.9.10/lib:/nix/store/r5ap5f8q14684ba3m7ar32gkxsip1a7j-libX11-1.6.5/lib:/nix/store/17ky9g0xsg9xd8nix4c9k3zx7draws61-libXtst-1.2.3/lib:/nix/store/3j61f9by7c8n0xvfasc7gpkxjxq0h1w0-libXScrnSaver-1.2.2/lib:/nix/store/5bvxg06wfz1vczzllqxy1hki2hl061qh-gconf-3.2.6/lib:/nix/store/dz0p1m05d956swc5h255ghnpl5cf312f-glib-2.56.0/lib:/nix/store/dz0p1m05d956swc5h255ghnpl5cf312f-glib-2.56.0/lib:/nix/store/697g790zw1yvpl1z910x7d0za9g7s0ay-nss-3.36.1/lib:/nix/store/697g790zw1yvpl1z910x7d0za9g7s0ay-nss-3.36.1/lib:/nix/store/697g790zw1yvpl1z910x7d0za9g7s0ay-nss-3.36.1/lib:/nix/store/jrq0qhh256ak6al8jpxgwn6ylszxq0kx-nspr-4.19/lib:/nix/store/2la3hqisinjdhjvf9y1djbx4qmpx4vja-franz-4.0.4/opt/franz:/nix/store/zvby2p1wxip27q8lw6sdfdzfqicbrkb7-alsa-lib-1.1.6/lib:/nix/store/339p4lw7vd8ikm4ysykni6qssi3j63wh-cups-2.2.6-lib/lib:/nix/store/d4p76cb1xw128mfv98bi1vsy8vjjcd6r-expat-2.2.5/lib:/nix/store/j95rd24lc8755x0l04369g4qmw9gf2vc-gcc-7.3.0-lib/lib
searching for dependencies of /nix/store/2la3hqisinjdhjvf9y1djbx4qmpx4vja-franz-4.0.4/opt/franz/libffmpeg.so
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2la3hqisinjdhjvf9y1djbx4qmpx4vja-franz-4.0.4/bin
patching script interpreter paths in /nix/store/2la3hqisinjdhjvf9y1djbx4qmpx4vja-franz-4.0.4
checking for references to /build in /nix/store/2la3hqisinjdhjvf9y1djbx4qmpx4vja-franz-4.0.4...
file /nix/store/2la3hqisinjdhjvf9y1djbx4qmpx4vja-franz-4.0.4/opt/franz/Franz had a PT_GNU_STACK program header, converted
/nix/store/2la3hqisinjdhjvf9y1djbx4qmpx4vja-franz-4.0.4
```
