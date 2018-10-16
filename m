From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.8 -> 8.0.0
Date: Tue, 16 Oct 2018 17:17:01 +0000
Message-ID: <48560.c430321633@nixpkgs.nixlore.dev>
In-Reply-To: <48560@nixpkgs.nixlore.dev>
References: <48560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48560#issuecomment-430321633
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48560&attempt_id=daff664a-1e48-41dc-a3e1-be6af6fa84fc)

Attempted: pkgsCross.armv7l-hf-multiplatform.nix

Partial log (click to expand)
```
gzipping man pages under /nix/store/v7a49j2xf4jvkqkbq2s0sma25d27g83a-nix-2.1.3-armv7l-unknown-linux-gnueabihf-man/share/man/
patching script interpreter paths in /nix/store/v7a49j2xf4jvkqkbq2s0sma25d27g83a-nix-2.1.3-armv7l-unknown-linux-gnueabihf-man
checking for references to /build in /nix/store/v7a49j2xf4jvkqkbq2s0sma25d27g83a-nix-2.1.3-armv7l-unknown-linux-gnueabihf-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/hxn6bzzcpdx90by1h06dkcigfzrpyd3i-nix-2.1.3-armv7l-unknown-linux-gnueabihf-doc
patching script interpreter paths in /nix/store/hxn6bzzcpdx90by1h06dkcigfzrpyd3i-nix-2.1.3-armv7l-unknown-linux-gnueabihf-doc
checking for references to /build in /nix/store/hxn6bzzcpdx90by1h06dkcigfzrpyd3i-nix-2.1.3-armv7l-unknown-linux-gnueabihf-doc...
shrinking RPATHs of ELF executables and libraries in /nix/store/h246gjwcsdndvbb3gmdj2f5fsz577ys6-nix-2.1.3-armv7l-unknown-linux-gnueabihf-debug
patching script interpreter paths in /nix/store/h246gjwcsdndvbb3gmdj2f5fsz577ys6-nix-2.1.3-armv7l-unknown-linux-gnueabihf-debug
checking for references to /build in /nix/store/h246gjwcsdndvbb3gmdj2f5fsz577ys6-nix-2.1.3-armv7l-unknown-linux-gnueabihf-debug...
/nix/store/02mrjcqpci3j1ghrc6maq2lrff9yzybm-nix-2.1.3-armv7l-unknown-linux-gnueabihf
```
