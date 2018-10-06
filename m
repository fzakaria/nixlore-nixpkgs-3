From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.2.0 -> 5.2.1 (18.09)
Date: Sat, 06 Oct 2018 03:00:32 +0000
Message-ID: <47952.c427540850@nixpkgs.nixlore.dev>
In-Reply-To: <47952@nixpkgs.nixlore.dev>
References: <47952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47952#issuecomment-427540850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47952&attempt_id=b374ef78-ad1e-48eb-beb4-e6c1b1255cec)

Attempted: dbeaver

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/dmwksh1934yrvraxzymg3sk8g1lhljr3-dbeaver-ce-5.2.1
shrinking /nix/store/dmwksh1934yrvraxzymg3sk8g1lhljr3-dbeaver-ce-5.2.1/dbeaver/plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.1.551.v20171108-1834/eclipse_1630.so
shrinking /nix/store/dmwksh1934yrvraxzymg3sk8g1lhljr3-dbeaver-ce-5.2.1/dbeaver/dbeaver
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/dmwksh1934yrvraxzymg3sk8g1lhljr3-dbeaver-ce-5.2.1/bin
patching script interpreter paths in /nix/store/dmwksh1934yrvraxzymg3sk8g1lhljr3-dbeaver-ce-5.2.1
checking for references to /build in /nix/store/dmwksh1934yrvraxzymg3sk8g1lhljr3-dbeaver-ce-5.2.1...
/nix/store/dmwksh1934yrvraxzymg3sk8g1lhljr3-dbeaver-ce-5.2.1
```
