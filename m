From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parity-ui: init at 0.1.1
Date: Sat, 05 May 2018 05:07:23 +0000
Message-ID: <39994.c386779893@nixpkgs.nixlore.dev>
In-Reply-To: <39994@nixpkgs.nixlore.dev>
References: <39994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39994#issuecomment-386779893
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39994&attempt_id=9c69ff24-ead5-4634-b7f7-29a13d98d9df)

Attempted: parity-ui

Partial log (click to expand)
```
building '/nix/store/x8gxprbglxrppiih1106x01f5809lqzv-parity-ui-0.1.1.drv'...
shrinking RPATHs of ELF executables and libraries in /nix/store/5zkwjfwdir4g7aklh777hdalkzi890pj-parity-ui-0.1.1
shrinking /nix/store/5zkwjfwdir4g7aklh777hdalkzi890pj-parity-ui-0.1.1/share/parity-ui/parity-ui
shrinking /nix/store/5zkwjfwdir4g7aklh777hdalkzi890pj-parity-ui-0.1.1/share/parity-ui/libnode.so
shrinking /nix/store/5zkwjfwdir4g7aklh777hdalkzi890pj-parity-ui-0.1.1/share/parity-ui/libffmpeg.so
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5zkwjfwdir4g7aklh777hdalkzi890pj-parity-ui-0.1.1
checking for references to /build in /nix/store/5zkwjfwdir4g7aklh777hdalkzi890pj-parity-ui-0.1.1...
file /nix/store/5zkwjfwdir4g7aklh777hdalkzi890pj-parity-ui-0.1.1/share/parity-ui/parity-ui had a PT_GNU_STACK program header, converted
/nix/store/5zkwjfwdir4g7aklh777hdalkzi890pj-parity-ui-0.1.1
```
