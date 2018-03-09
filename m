From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf: 20170709 -> 20180129
Date: Fri, 09 Mar 2018 05:41:51 +0000
Message-ID: <36606.c371719272@nixpkgs.nixlore.dev>
In-Reply-To: <36606@nixpkgs.nixlore.dev>
References: <36606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36606#issuecomment-371719272
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36606&attempt_id=f9256b0d-03c3-4bc7-a698-0af97efa11b1)

Partial log (click to expand)
```
Not building archive library libdwarf.a
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/42rw668b8h1zk4dvwlbdrknaf7vadlk5-libdwarf-20180129
shrinking /nix/store/42rw668b8h1zk4dvwlbdrknaf7vadlk5-libdwarf-20180129/lib/libdwarf.so.1
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/42rw668b8h1zk4dvwlbdrknaf7vadlk5-libdwarf-20180129/lib 
patching script interpreter paths in /nix/store/42rw668b8h1zk4dvwlbdrknaf7vadlk5-libdwarf-20180129
checking for references to /tmp/nix-build-libdwarf-20180129.drv-0 in /nix/store/42rw668b8h1zk4dvwlbdrknaf7vadlk5-libdwarf-20180129...
/nix/store/42rw668b8h1zk4dvwlbdrknaf7vadlk5-libdwarf-20180129
```
