From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.go-x11-client: init at 0.0.4.1
Date: Wed, 19 Sep 2018 09:52:02 +0000
Message-ID: <46885.c422734514@nixpkgs.nixlore.dev>
In-Reply-To: <46885@nixpkgs.nixlore.dev>
References: <46885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46885#issuecomment-422734514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46885&attempt_id=33a3864d-722f-41b1-bb69-f446d8d93960)

Attempted: deepin.go-x11-client

Partial log (click to expand)
```
cp *.go /nix/store/ihw9vihz35hddpprfm5f05km3d70wczx-go-x11-client-0.0.4.1/share/gocode/src/github.com/linuxdeepin/go-x11-client
cp -r ext /nix/store/ihw9vihz35hddpprfm5f05km3d70wczx-go-x11-client-0.0.4.1/share/gocode/src/github.com/linuxdeepin/go-x11-client
cp -r util /nix/store/ihw9vihz35hddpprfm5f05km3d70wczx-go-x11-client-0.0.4.1/share/gocode/src/github.com/linuxdeepin/go-x11-client
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ihw9vihz35hddpprfm5f05km3d70wczx-go-x11-client-0.0.4.1
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ihw9vihz35hddpprfm5f05km3d70wczx-go-x11-client-0.0.4.1
/nix/store/ihw9vihz35hddpprfm5f05km3d70wczx-go-x11-client-0.0.4.1/share/gocode/src/github.com/linuxdeepin/go-x11-client/util/tool/gen-keysymdef/gen.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/ihw9vihz35hddpprfm5f05km3d70wczx-go-x11-client-0.0.4.1...
/nix/store/ihw9vihz35hddpprfm5f05km3d70wczx-go-x11-client-0.0.4.1
```
