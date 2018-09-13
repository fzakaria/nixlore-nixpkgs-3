From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-builder: add ctags
Date: Thu, 13 Sep 2018 08:11:20 +0000
Message-ID: <46594.c420921751@nixpkgs.nixlore.dev>
In-Reply-To: <46594@nixpkgs.nixlore.dev>
References: <46594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46594#issuecomment-420921751
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46594&attempt_id=5fb0ce01-1c43-42f3-80f7-d56a8877d232)

Attempted: gnome-builder

Partial log (click to expand)
```
/nix/store/9l1vwk4pn47his2wvzvgylzh5mdbgnyz-gnome-builder-3.28.4/lib/gnome-builder/plugins/npm_plugin.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/9l1vwk4pn47his2wvzvgylzh5mdbgnyz-gnome-builder-3.28.4/lib/gnome-builder/plugins/python_gi_imports_completion.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/9l1vwk4pn47his2wvzvgylzh5mdbgnyz-gnome-builder-3.28.4/lib/gnome-builder/plugins/rust_langserv_plugin.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python"
/nix/store/9l1vwk4pn47his2wvzvgylzh5mdbgnyz-gnome-builder-3.28.4/lib/gnome-builder/plugins/go_langserver_plugin.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/9l1vwk4pn47his2wvzvgylzh5mdbgnyz-gnome-builder-3.28.4/lib/gnome-builder/plugins/mono_plugin.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/9l1vwk4pn47his2wvzvgylzh5mdbgnyz-gnome-builder-3.28.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/yac8gxvrzyjcq0nd4hwv56jc4ng66k1k-gnome-builder-3.28.4-devdoc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/yac8gxvrzyjcq0nd4hwv56jc4ng66k1k-gnome-builder-3.28.4-devdoc
checking for references to /build in /nix/store/yac8gxvrzyjcq0nd4hwv56jc4ng66k1k-gnome-builder-3.28.4-devdoc...
```
