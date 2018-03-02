From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stubby: init at 0.2.2
Date: Fri, 02 Mar 2018 16:21:38 +0000
Message-ID: <36225.c369970972@nixpkgs.nixlore.dev>
In-Reply-To: <36225@nixpkgs.nixlore.dev>
References: <36225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36225#issuecomment-369970972
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36225&attempt_id=619febca-7e37-404c-89a7-71d3908bb990)

Partial log (click to expand)
```
make[1]: Leaving directory '/build/source'
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hxn49iq4s9cf6lsi5gk7vfc8j4vqp12m-stubby-0.2.2
shrinking /nix/store/hxn49iq4s9cf6lsi5gk7vfc8j4vqp12m-stubby-0.2.2/bin/stubby
gzipping man pages under /nix/store/hxn49iq4s9cf6lsi5gk7vfc8j4vqp12m-stubby-0.2.2/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hxn49iq4s9cf6lsi5gk7vfc8j4vqp12m-stubby-0.2.2/bin
patching script interpreter paths in /nix/store/hxn49iq4s9cf6lsi5gk7vfc8j4vqp12m-stubby-0.2.2
checking for references to /build in /nix/store/hxn49iq4s9cf6lsi5gk7vfc8j4vqp12m-stubby-0.2.2...
/nix/store/hxn49iq4s9cf6lsi5gk7vfc8j4vqp12m-stubby-0.2.2
```
