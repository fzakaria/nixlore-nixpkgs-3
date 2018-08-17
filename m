From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf: 20180527 -> 20180809
Date: Fri, 17 Aug 2018 06:18:15 +0000
Message-ID: <45194.c413768966@nixpkgs.nixlore.dev>
In-Reply-To: <45194@nixpkgs.nixlore.dev>
References: <45194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45194#issuecomment-413768966
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45194&attempt_id=27dd8d81-af66-44a9-b2bb-95dbdc1d848d)

Attempted: libdwarf

Partial log (click to expand)
```
Not building archive library libdwarf.a
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/si7zm1hlv2flpznjhaf6pag5mk1d4wql-libdwarf-20180809
shrinking /nix/store/si7zm1hlv2flpznjhaf6pag5mk1d4wql-libdwarf-20180809/lib/libdwarf.so.1
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/si7zm1hlv2flpznjhaf6pag5mk1d4wql-libdwarf-20180809/lib
patching script interpreter paths in /nix/store/si7zm1hlv2flpznjhaf6pag5mk1d4wql-libdwarf-20180809
checking for references to /build in /nix/store/si7zm1hlv2flpznjhaf6pag5mk1d4wql-libdwarf-20180809...
/nix/store/si7zm1hlv2flpznjhaf6pag5mk1d4wql-libdwarf-20180809
```
