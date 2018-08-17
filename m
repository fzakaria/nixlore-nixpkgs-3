From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musescore: 2.3.1 -> 2.3.2
Date: Fri, 17 Aug 2018 05:53:42 +0000
Message-ID: <45189.c413765062@nixpkgs.nixlore.dev>
In-Reply-To: <45189@nixpkgs.nixlore.dev>
References: <45189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45189#issuecomment-413765062
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45189&attempt_id=4ce3f186-05e1-4ae9-b8cf-0fc5e57d860d)

Attempted: musescore

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/09gg20x1989adnf31dad3vcl6y66wgcm-musescore-2.3.2
shrinking /nix/store/09gg20x1989adnf31dad3vcl6y66wgcm-musescore-2.3.2/bin/mscore
gzipping man pages under /nix/store/09gg20x1989adnf31dad3vcl6y66wgcm-musescore-2.3.2/share/man/
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/09gg20x1989adnf31dad3vcl6y66wgcm-musescore-2.3.2/bin
patching script interpreter paths in /nix/store/09gg20x1989adnf31dad3vcl6y66wgcm-musescore-2.3.2
checking for references to /build in /nix/store/09gg20x1989adnf31dad3vcl6y66wgcm-musescore-2.3.2...
postPatchMkspecs
/nix/store/09gg20x1989adnf31dad3vcl6y66wgcm-musescore-2.3.2
```
