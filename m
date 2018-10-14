From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spectmorph: init at 0.4.1
Date: Sun, 14 Oct 2018 22:42:36 +0000
Message-ID: <48362.c429669700@nixpkgs.nixlore.dev>
In-Reply-To: <48362@nixpkgs.nixlore.dev>
References: <48362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48362#issuecomment-429669700
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48362&attempt_id=545be723-9ed6-444f-8594-cd529df00ba2)

Attempted: spectmorph

Partial log (click to expand)
```
shrinking /nix/store/820538ihvgq9a46c34bz2gfbmhj4nv69-spectmorph-0.4.1/bin/smsfimport
shrinking /nix/store/820538ihvgq9a46c34bz2gfbmhj4nv69-spectmorph-0.4.1/bin/smfiledialog
shrinking /nix/store/820538ihvgq9a46c34bz2gfbmhj4nv69-spectmorph-0.4.1/bin/smsampleedit
gzipping man pages under /nix/store/820538ihvgq9a46c34bz2gfbmhj4nv69-spectmorph-0.4.1/share/man/
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/820538ihvgq9a46c34bz2gfbmhj4nv69-spectmorph-0.4.1/lib  /nix/store/820538ihvgq9a46c34bz2gfbmhj4nv69-spectmorph-0.4.1/bin
patching script interpreter paths in /nix/store/820538ihvgq9a46c34bz2gfbmhj4nv69-spectmorph-0.4.1
checking for references to /build in /nix/store/820538ihvgq9a46c34bz2gfbmhj4nv69-spectmorph-0.4.1...
postPatchMkspecs
/nix/store/820538ihvgq9a46c34bz2gfbmhj4nv69-spectmorph-0.4.1
```
