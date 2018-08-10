From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] libdigidoc, libdigidocpp, qdigidoc updates
Date: Fri, 10 Aug 2018 11:04:19 +0000
Message-ID: <43068.c412051084@nixpkgs.nixlore.dev>
In-Reply-To: <43068@nixpkgs.nixlore.dev>
References: <43068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43068#issuecomment-412051084
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43068&attempt_id=0ddd1dc0-1381-47d7-b687-60a500b806eb)

Attempted: libdigidoc, libdigidocpp, qdigidoc

Partial log (click to expand)
```
shrinking /nix/store/9nqsa9b6zsdh02385f8nxkl96v3a1pj7-qdigidoc-3.13.6/bin/.qdigidocclient-wrapped
gzipping man pages under /nix/store/9nqsa9b6zsdh02385f8nxkl96v3a1pj7-qdigidoc-3.13.6/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9nqsa9b6zsdh02385f8nxkl96v3a1pj7-qdigidoc-3.13.6/bin
patching script interpreter paths in /nix/store/9nqsa9b6zsdh02385f8nxkl96v3a1pj7-qdigidoc-3.13.6
checking for references to /build in /nix/store/9nqsa9b6zsdh02385f8nxkl96v3a1pj7-qdigidoc-3.13.6...
postPatchMkspecs
/nix/store/h10bynjxzjhab4z8dzh4pfz3cpdryk4h-libdigidoc-3.10.4
/nix/store/a8hlk4rn4cnlnr5rnvf8jk4nwfdia7k6-libdigidocpp-3.13.6
/nix/store/9nqsa9b6zsdh02385f8nxkl96v3a1pj7-qdigidoc-3.13.6
```
