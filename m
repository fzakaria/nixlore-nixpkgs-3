From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-builder: add ctags
Date: Thu, 13 Sep 2018 08:19:26 +0000
Message-ID: <46594.c420924076@nixpkgs.nixlore.dev>
In-Reply-To: <46594@nixpkgs.nixlore.dev>
References: <46594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46594#issuecomment-420924076
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46594&attempt_id=72a6a68f-0f54-4622-9e7c-4ae0260d65bb)

Attempted: gnome-builder

Partial log (click to expand)
```
/nix/store/a1w9pva9bq297mxqc41a8sh9gy9v1ami-gnome-builder-3.28.4/lib/gnome-builder/plugins/go_langserver_plugin.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3"
/nix/store/a1w9pva9bq297mxqc41a8sh9gy9v1ami-gnome-builder-3.28.4/lib/gnome-builder/plugins/find_other_file.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3"
/nix/store/a1w9pva9bq297mxqc41a8sh9gy9v1ami-gnome-builder-3.28.4/lib/gnome-builder/plugins/eslint_plugin.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3"
/nix/store/a1w9pva9bq297mxqc41a8sh9gy9v1ami-gnome-builder-3.28.4/lib/gnome-builder/plugins/cargo_plugin.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/a1w9pva9bq297mxqc41a8sh9gy9v1ami-gnome-builder-3.28.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/lhlm5hgmjqb09agangzjmdyshiqyjlkl-gnome-builder-3.28.4-devdoc
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/lhlm5hgmjqb09agangzjmdyshiqyjlkl-gnome-builder-3.28.4-devdoc
checking for references to /build in /nix/store/lhlm5hgmjqb09agangzjmdyshiqyjlkl-gnome-builder-3.28.4-devdoc...
/nix/store/a1w9pva9bq297mxqc41a8sh9gy9v1ami-gnome-builder-3.28.4
```
