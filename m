From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: 1.1.1 -> 1.1.2
Date: Thu, 20 Sep 2018 21:14:45 +0000
Message-ID: <47057.c423335710@nixpkgs.nixlore.dev>
In-Reply-To: <47057@nixpkgs.nixlore.dev>
References: <47057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47057#issuecomment-423335710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47057&attempt_id=4be810ad-d0f3-472b-9e96-9c37603f6d5c)

Attempted: fwupd

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/ps93588pizg0nldlz08nyy08ki6wzfd1-fwupd-1.1.2-installedTests
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/ps93588pizg0nldlz08nyy08ki6wzfd1-fwupd-1.1.2-installedTests
checking for references to /build in /nix/store/ps93588pizg0nldlz08nyy08ki6wzfd1-fwupd-1.1.2-installedTests...
Wrapping program /nix/store/h1ajp0p49bwmh89sh0a1qap38rxg1k8n-fwupd-1.1.2/bin/fwupdmgr
Wrapping program /nix/store/h1ajp0p49bwmh89sh0a1qap38rxg1k8n-fwupd-1.1.2/bin/dfu-tool
Wrapping program /nix/store/h1ajp0p49bwmh89sh0a1qap38rxg1k8n-fwupd-1.1.2/libexec/fwupd/fwupd
Wrapping program /nix/store/h1ajp0p49bwmh89sh0a1qap38rxg1k8n-fwupd-1.1.2/libexec/fwupd/fwupdate
Wrapping program /nix/store/h1ajp0p49bwmh89sh0a1qap38rxg1k8n-fwupd-1.1.2/libexec/fwupd/fwupdtool
/nix/store/h1ajp0p49bwmh89sh0a1qap38rxg1k8n-fwupd-1.1.2
```
