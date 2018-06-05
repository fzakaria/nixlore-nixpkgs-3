From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.0.6 -> 5.1.0
Date: Tue, 05 Jun 2018 08:52:23 +0000
Message-ID: <41468.c394632929@nixpkgs.nixlore.dev>
In-Reply-To: <41468@nixpkgs.nixlore.dev>
References: <41468@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41468#issuecomment-394632929
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41468&attempt_id=50d4d4ef-b1e1-4b74-b603-5cc0b448f2b5)

Attempted: dbeaver

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/zv77vlfpyk37ki74xi4vldbqqk4yw2bx-dbeaver-ce-5.1.0
shrinking /nix/store/zv77vlfpyk37ki74xi4vldbqqk4yw2bx-dbeaver-ce-5.1.0/dbeaver/plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.1.551.v20171108-1834/eclipse_1630.so
shrinking /nix/store/zv77vlfpyk37ki74xi4vldbqqk4yw2bx-dbeaver-ce-5.1.0/dbeaver/dbeaver
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/zv77vlfpyk37ki74xi4vldbqqk4yw2bx-dbeaver-ce-5.1.0/bin
patching script interpreter paths in /nix/store/zv77vlfpyk37ki74xi4vldbqqk4yw2bx-dbeaver-ce-5.1.0
checking for references to /build in /nix/store/zv77vlfpyk37ki74xi4vldbqqk4yw2bx-dbeaver-ce-5.1.0...
/nix/store/zv77vlfpyk37ki74xi4vldbqqk4yw2bx-dbeaver-ce-5.1.0
```
