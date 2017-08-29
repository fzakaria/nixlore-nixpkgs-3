From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ixgbevf: 4.1.2 -> 4.2.1
Date: Tue, 29 Aug 2017 07:29:22 +0000
Message-ID: <28661.c325579092@nixpkgs.nixlore.dev>
In-Reply-To: <28661@nixpkgs.nixlore.dev>
References: <28661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28661#issuecomment-325579092
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same problem as https://github.com/NixOS/nixpkgs/pull/28662

```
In file included from /nix/store/48b4c1zjl5b8l2f70q9hav9kyr7gbwga-linux-3.18.0-dev/lib/modules/3.18.0/source/include/linux/compiler.h:54:0,
                 from /nix/store/48b4c1zjl5b8l2f70q9hav9kyr7gbwga-linux-3.18.0-dev/lib/modules/3.18.0/source/include/uapi/linux/stddef.h:1,
                 from /nix/store/48b4c1zjl5b8l2f70q9hav9kyr7gbwga-linux-3.18.0-dev/lib/modules/3.18.0/source/include/linux/stddef.h:4,
                 from /nix/store/48b4c1zjl5b8l2f70q9hav9kyr7gbwga-linux-3.18.0-dev/lib/modules/3.18.0/source/include/uapi/linux/posix_types.h:4,
                 from /nix/store/48b4c1zjl5b8l2f70q9hav9kyr7gbwga-linux-3.18.0-dev/lib/modules/3.18.0/source/include/uapi/linux/types.h:13,
                 from /nix/store/48b4c1zjl5b8l2f70q9hav9kyr7gbwga-linux-3.18.0-dev/lib/modules/3.18.0/source/include/linux/types.h:5,
                 from /tmp/nix-build-ixgbevf-4.2.1-3.18.0.drv-0/ixgbevf-4.2.1/src/ixgbevf_main.c:29:
/nix/store/48b4c1zjl5b8l2f70q9hav9kyr7gbwga-linux-3.18.0-dev/lib/modules/3.18.0/source/include/linux/compiler-gcc.h:107:30: fatal error: linux/compiler-gcc6.h: No such file or directory
 #include gcc_header(__GNUC__)
                              ^
compilation terminated.
```
