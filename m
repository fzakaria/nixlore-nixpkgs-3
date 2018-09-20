From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glxinfo: 8.3.0 -> 8.4.0
Date: Thu, 20 Sep 2018 10:02:12 +0000
Message-ID: <46943.c423122910@nixpkgs.nixlore.dev>
In-Reply-To: <46943@nixpkgs.nixlore.dev>
References: <46943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46943#issuecomment-423122910
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46943&attempt_id=6c93f8c5-2a33-409d-91a8-1848b34d1bed)

Attempted: glxinfo

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/a8s28gjbgq0rihy405zi9g9j7hjnnsf9-glxinfo-8.4.0
shrinking /nix/store/a8s28gjbgq0rihy405zi9g9j7hjnnsf9-glxinfo-8.4.0/bin/es2_info
shrinking /nix/store/a8s28gjbgq0rihy405zi9g9j7hjnnsf9-glxinfo-8.4.0/bin/es2gears
shrinking /nix/store/a8s28gjbgq0rihy405zi9g9j7hjnnsf9-glxinfo-8.4.0/bin/glxinfo
shrinking /nix/store/a8s28gjbgq0rihy405zi9g9j7hjnnsf9-glxinfo-8.4.0/bin/glxgears
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a8s28gjbgq0rihy405zi9g9j7hjnnsf9-glxinfo-8.4.0/bin
patching script interpreter paths in /nix/store/a8s28gjbgq0rihy405zi9g9j7hjnnsf9-glxinfo-8.4.0
checking for references to /build in /nix/store/a8s28gjbgq0rihy405zi9g9j7hjnnsf9-glxinfo-8.4.0...
/nix/store/a8s28gjbgq0rihy405zi9g9j7hjnnsf9-glxinfo-8.4.0
```
