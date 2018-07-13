From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mytetra: 1.42.2 -> 1.43.27
Date: Fri, 13 Jul 2018 07:02:44 +0000
Message-ID: <43462.c404745304@nixpkgs.nixlore.dev>
In-Reply-To: <43462@nixpkgs.nixlore.dev>
References: <43462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43462#issuecomment-404745304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43462&attempt_id=1e0a0352-801c-426c-82fb-0706b98d97c7)

Attempted: mytetra

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/4800fx08fm3yb5gn6csm14gsv8w1vcd5-mytetra-1.43.27
shrinking /nix/store/4800fx08fm3yb5gn6csm14gsv8w1vcd5-mytetra-1.43.27/bin/mytetra
strip is /nix/store/0pjsgkxz0rp5baycq5sp2s72lrr5q9sg-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4800fx08fm3yb5gn6csm14gsv8w1vcd5-mytetra-1.43.27/bin
patching script interpreter paths in /nix/store/4800fx08fm3yb5gn6csm14gsv8w1vcd5-mytetra-1.43.27
checking for references to /build in /nix/store/4800fx08fm3yb5gn6csm14gsv8w1vcd5-mytetra-1.43.27...
postPatchMkspecs
postPatchMkspecs
/nix/store/4800fx08fm3yb5gn6csm14gsv8w1vcd5-mytetra-1.43.27
```
