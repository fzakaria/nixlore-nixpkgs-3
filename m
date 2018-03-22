From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chuck: fix darwin build
Date: Thu, 22 Mar 2018 16:58:59 +0000
Message-ID: <37246.c375380498@nixpkgs.nixlore.dev>
In-Reply-To: <37246@nixpkgs.nixlore.dev>
References: <37246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37246#issuecomment-375380498
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37246&attempt_id=71e737de-e3e6-40c1-a48a-67945a75b523)

Attempted: chuck

Partial log (click to expand)
```
make: Leaving directory '/build/chuck-1.3.5.2/src'
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g9y1hwazzhvbhaywcjj429baqlhi5qqg-chuck-1.3.5.2
shrinking /nix/store/g9y1hwazzhvbhaywcjj429baqlhi5qqg-chuck-1.3.5.2/bin/chuck
strip is /nix/store/fzawmqln44kzgaf4x36h1wycfsamgnnl-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g9y1hwazzhvbhaywcjj429baqlhi5qqg-chuck-1.3.5.2/bin
patching script interpreter paths in /nix/store/g9y1hwazzhvbhaywcjj429baqlhi5qqg-chuck-1.3.5.2
checking for references to /build in /nix/store/g9y1hwazzhvbhaywcjj429baqlhi5qqg-chuck-1.3.5.2...
/nix/store/g9y1hwazzhvbhaywcjj429baqlhi5qqg-chuck-1.3.5.2
```
