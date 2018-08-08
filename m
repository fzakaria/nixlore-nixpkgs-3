From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tengine: init init at v2.2.2
Date: Wed, 08 Aug 2018 08:45:37 +0000
Message-ID: <44146.c411333493@nixpkgs.nixlore.dev>
In-Reply-To: <44146@nixpkgs.nixlore.dev>
References: <44146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44146#issuecomment-411333493
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44146&attempt_id=72cda917-6739-49e8-b597-f94c4b57bc55)

Attempted: tengine

Partial log (click to expand)
```
test -f 'objs/ngx_auto_config.h' && cp 'objs/ngx_auto_config.h' '/nix/store/5chz7isvbhb5jd2nl9ilj31b80m0vh9d-tengine-2.2.2/include'
make[1]: Leaving directory '/build/tengine-tengine-2.2.2'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5chz7isvbhb5jd2nl9ilj31b80m0vh9d-tengine-2.2.2
shrinking /nix/store/5chz7isvbhb5jd2nl9ilj31b80m0vh9d-tengine-2.2.2/bin/nginx
strip is /nix/store/1hi76hr87bd1y1q1qjk0lv8nmcjip1c8-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5chz7isvbhb5jd2nl9ilj31b80m0vh9d-tengine-2.2.2/bin
patching script interpreter paths in /nix/store/5chz7isvbhb5jd2nl9ilj31b80m0vh9d-tengine-2.2.2
/nix/store/5chz7isvbhb5jd2nl9ilj31b80m0vh9d-tengine-2.2.2/bin/dso_tool: interpreter directive changed from "/bin/sh" to "/nix/store/dkh7l9a4sx7zqh8riqbj3z21sz25p8xy-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/5chz7isvbhb5jd2nl9ilj31b80m0vh9d-tengine-2.2.2...
```
