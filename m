From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 5.2.1 -> 5.2.2 (18.09)
Date: Mon, 15 Oct 2018 01:03:53 +0000
Message-ID: <48442.c429679640@nixpkgs.nixlore.dev>
In-Reply-To: <48442@nixpkgs.nixlore.dev>
References: <48442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48442#issuecomment-429679640
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48442&attempt_id=d260b89c-f3bf-4a1f-9a8a-abd017f2285e)

Attempted: dbeaver

Partial log (click to expand)
```
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/kq7firxmb58n8w9blqrvnn75k84zggx8-dbeaver-ce-5.2.2
shrinking /nix/store/kq7firxmb58n8w9blqrvnn75k84zggx8-dbeaver-ce-5.2.2/dbeaver/plugins/org.eclipse.equinox.launcher.gtk.linux.x86_64_1.1.551.v20171108-1834/eclipse_1630.so
shrinking /nix/store/kq7firxmb58n8w9blqrvnn75k84zggx8-dbeaver-ce-5.2.2/dbeaver/dbeaver
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kq7firxmb58n8w9blqrvnn75k84zggx8-dbeaver-ce-5.2.2/bin
patching script interpreter paths in /nix/store/kq7firxmb58n8w9blqrvnn75k84zggx8-dbeaver-ce-5.2.2
checking for references to /build in /nix/store/kq7firxmb58n8w9blqrvnn75k84zggx8-dbeaver-ce-5.2.2...
/nix/store/kq7firxmb58n8w9blqrvnn75k84zggx8-dbeaver-ce-5.2.2
```
