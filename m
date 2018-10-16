From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpxsee: 5.18 -> 6.2
Date: Tue, 16 Oct 2018 05:31:42 +0000
Message-ID: <48513.c430106189@nixpkgs.nixlore.dev>
In-Reply-To: <48513@nixpkgs.nixlore.dev>
References: <48513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48513#issuecomment-430106189
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48513&attempt_id=89e602d9-26ea-4c54-8f62-4b500e5bb630)

Attempted: gpxsee

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/mgik4x8fnzxaqr6cynwri3k9y15shpzn-gpxsee-6.2
shrinking /nix/store/mgik4x8fnzxaqr6cynwri3k9y15shpzn-gpxsee-6.2/bin/GPXSee
strip is /nix/store/vcc4svb8gy29g4pam2zja6llkbcwsyiq-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/mgik4x8fnzxaqr6cynwri3k9y15shpzn-gpxsee-6.2/bin
patching script interpreter paths in /nix/store/mgik4x8fnzxaqr6cynwri3k9y15shpzn-gpxsee-6.2
checking for references to /build in /nix/store/mgik4x8fnzxaqr6cynwri3k9y15shpzn-gpxsee-6.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/mgik4x8fnzxaqr6cynwri3k9y15shpzn-gpxsee-6.2
```
