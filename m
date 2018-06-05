From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.0.6 -> 5.1.0 (18.03)
Date: Tue, 05 Jun 2018 11:30:28 +0000
Message-ID: <41469.c394675593@nixpkgs.nixlore.dev>
In-Reply-To: <41469@nixpkgs.nixlore.dev>
References: <41469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41469#issuecomment-394675593
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41469&attempt_id=1278236b-e894-447b-ba14-4b08ff96c230)

Attempted: dbeaver

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cpw1allypj1kx1rmc7hbxspaiw9hv7qc-dbeaver-ce-5.1.0
shrinking /nix/store/cpw1allypj1kx1rmc7hbxspaiw9hv7qc-dbeaver-ce-5.1.0/dbeaver/plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.1.551.v20171108-1834/eclipse_1630.so
shrinking /nix/store/cpw1allypj1kx1rmc7hbxspaiw9hv7qc-dbeaver-ce-5.1.0/dbeaver/dbeaver
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cpw1allypj1kx1rmc7hbxspaiw9hv7qc-dbeaver-ce-5.1.0/bin
patching script interpreter paths in /nix/store/cpw1allypj1kx1rmc7hbxspaiw9hv7qc-dbeaver-ce-5.1.0
checking for references to /build in /nix/store/cpw1allypj1kx1rmc7hbxspaiw9hv7qc-dbeaver-ce-5.1.0...
/nix/store/cpw1allypj1kx1rmc7hbxspaiw9hv7qc-dbeaver-ce-5.1.0
```
