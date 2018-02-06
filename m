From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] diff-pdf: init at 2017-12-30.
Date: Tue, 06 Feb 2018 18:08:24 +0000
Message-ID: <34674.c363512538@nixpkgs.nixlore.dev>
In-Reply-To: <34674@nixpkgs.nixlore.dev>
References: <34674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34674#issuecomment-363512538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34674&attempt_id=8a8fed90-8318-47ce-a97f-8570293ed7bf)

Partial log (click to expand)
```
make[1]: Leaving directory '/tmp/nix-build-diff-pdf-2017-12-30.drv-0/source'
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/06ckwnng0g0fb3fzaixpxq4dklyxak1w-diff-pdf-2017-12-30
shrinking /nix/store/06ckwnng0g0fb3fzaixpxq4dklyxak1w-diff-pdf-2017-12-30/bin/diff-pdf
strip is /nix/store/5qj61lcvzlap87rf6blvf8p577d482bv-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/06ckwnng0g0fb3fzaixpxq4dklyxak1w-diff-pdf-2017-12-30/bin 
patching script interpreter paths in /nix/store/06ckwnng0g0fb3fzaixpxq4dklyxak1w-diff-pdf-2017-12-30
checking for references to /tmp/nix-build-diff-pdf-2017-12-30.drv-0 in /nix/store/06ckwnng0g0fb3fzaixpxq4dklyxak1w-diff-pdf-2017-12-30...
/nix/store/06ckwnng0g0fb3fzaixpxq4dklyxak1w-diff-pdf-2017-12-30
```
