From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add more deepin packages
Date: Sat, 08 Sep 2018 16:14:00 +0000
Message-ID: <46373.c419654585@nixpkgs.nixlore.dev>
In-Reply-To: <46373@nixpkgs.nixlore.dev>
References: <46373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46373#issuecomment-419654585
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46373&attempt_id=b96cac0d-2589-42ff-8e5b-097d94f8ba2a)

Attempted: deepin.deepin-sound-theme, deepin.go-gir-generator, deepin.go-lib, deepin.go-dbus-generator, deepin.go-dbus-factory, deepin.dbus-factory

Partial log (click to expand)
```
2018/09/08 16:13:57 Generate "golang" code for service:"org.freedesktop.timedate1" interface:"org.freedesktop.timedate1" ObjectName:"Timedate1"
2018/09/08 16:13:57 Generate "golang" code for service:"com.deepin.download.service" interface:"com.deepin.download.service" ObjectName:"Service"
2018/09/08 16:13:57 Generate "golang" code for service:"com.deepin.dde.Launcher" interface:"com.deepin.dde.Launcher" ObjectName:"Launcher"
copying go source files to /nix/store/4lfqfl1cm320dx2m3h177qhd1b4aqgcw-dbus-factory-3.1.17/share/gocode/src ...
make[1]: Leaving directory '/build/source/in.json'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4lfqfl1cm320dx2m3h177qhd1b4aqgcw-dbus-factory-3.1.17
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/4lfqfl1cm320dx2m3h177qhd1b4aqgcw-dbus-factory-3.1.17
checking for references to /build in /nix/store/4lfqfl1cm320dx2m3h177qhd1b4aqgcw-dbus-factory-3.1.17...
```
