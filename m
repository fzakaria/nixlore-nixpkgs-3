From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.trash: f68ad25a -> 0.9.1
Date: Wed, 11 Jul 2018 18:55:21 +0000
Message-ID: <43361.c404274666@nixpkgs.nixlore.dev>
In-Reply-To: <43361@nixpkgs.nixlore.dev>
References: <43361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43361#issuecomment-404274666
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43361&attempt_id=15021d93-b965-43fd-99df-513ec67279fe)

Attempted: darwin.trash

Partial log (click to expand)
```

---- Generating manpage from POD file:
======================================
pod2man --section=1 --center="trash" --date="2018-07-11" trash.pod > trash.1
installing
post-installation fixup
gzipping man pages under /nix/store/0r03n3k552rimvdy19wpk8br6mxfwn3n-trash-0.9.1/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0r03n3k552rimvdy19wpk8br6mxfwn3n-trash-0.9.1/bin
patching script interpreter paths in /nix/store/0r03n3k552rimvdy19wpk8br6mxfwn3n-trash-0.9.1
```
