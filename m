From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.1.5 -> 5.1.6
Date: Tue, 28 Aug 2018 16:13:32 +0000
Message-ID: <45710.c416647234@nixpkgs.nixlore.dev>
In-Reply-To: <45710@nixpkgs.nixlore.dev>
References: <45710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45710#issuecomment-416647234
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45710&attempt_id=95b73566-f384-4775-a691-c738e1b1d83f)

Attempted: dbeaver

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/pws3pzfq0djvk1a59adkk456nkqnc48w-dbeaver-ce-5.1.6
shrinking /nix/store/pws3pzfq0djvk1a59adkk456nkqnc48w-dbeaver-ce-5.1.6/dbeaver/plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.1.551.v20171108-1834/eclipse_1630.so
shrinking /nix/store/pws3pzfq0djvk1a59adkk456nkqnc48w-dbeaver-ce-5.1.6/dbeaver/dbeaver
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/pws3pzfq0djvk1a59adkk456nkqnc48w-dbeaver-ce-5.1.6/bin
patching script interpreter paths in /nix/store/pws3pzfq0djvk1a59adkk456nkqnc48w-dbeaver-ce-5.1.6
checking for references to /build in /nix/store/pws3pzfq0djvk1a59adkk456nkqnc48w-dbeaver-ce-5.1.6...
/nix/store/pws3pzfq0djvk1a59adkk456nkqnc48w-dbeaver-ce-5.1.6
```
