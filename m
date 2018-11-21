From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtf: init at 0.4.0
Date: Wed, 21 Nov 2018 23:11:51 +0000
Message-ID: <50860.c440844055@nixpkgs.nixlore.dev>
In-Reply-To: <50860@nixpkgs.nixlore.dev>
References: <50860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50860#issuecomment-440844055
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50860&attempt_id=eb178e18-e8a1-4fc3-8c0b-80aec9334e5e)

Attempted: wtf

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/394kdznwzk6rn612ydiqsp6czjabr724-wtf-0.4.0-bin
shrinking /nix/store/394kdznwzk6rn612ydiqsp6czjabr724-wtf-0.4.0-bin/bin/wtf
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/394kdznwzk6rn612ydiqsp6czjabr724-wtf-0.4.0-bin/bin
patching script interpreter paths in /nix/store/394kdznwzk6rn612ydiqsp6czjabr724-wtf-0.4.0-bin
checking for references to /build in /nix/store/394kdznwzk6rn612ydiqsp6czjabr724-wtf-0.4.0-bin...
strip is /nix/store/rpbg8gmqxhz8g61p1plz5d2srs84pvmv-binutils-2.30/bin/strip
/nix/store/394kdznwzk6rn612ydiqsp6czjabr724-wtf-0.4.0-bin
```
