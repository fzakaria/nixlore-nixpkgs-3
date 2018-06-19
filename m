From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.libmateweather: 1.20.0 -> 1.20.1
Date: Tue, 19 Jun 2018 15:19:12 +0000
Message-ID: <42241.c398437727@nixpkgs.nixlore.dev>
In-Reply-To: <42241@nixpkgs.nixlore.dev>
References: <42241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42241#issuecomment-398437727
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42241&attempt_id=56026b1d-6d56-41ec-b263-6924ffb61b55)

Attempted: mate.libmateweather

Partial log (click to expand)
```
post-installation fixup
Removing /nix/store/whj441jm72g77rpdp0hxsgq00p90b281-libmateweather-1.20.1/share/gtk-doc
rmdir: failed to remove '/nix/store/whj441jm72g77rpdp0hxsgq00p90b281-libmateweather-1.20.1/share': Directory not empty
shrinking RPATHs of ELF executables and libraries in /nix/store/whj441jm72g77rpdp0hxsgq00p90b281-libmateweather-1.20.1
shrinking /nix/store/whj441jm72g77rpdp0hxsgq00p90b281-libmateweather-1.20.1/lib/libmateweather.so.1.6.9
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/whj441jm72g77rpdp0hxsgq00p90b281-libmateweather-1.20.1/lib
patching script interpreter paths in /nix/store/whj441jm72g77rpdp0hxsgq00p90b281-libmateweather-1.20.1
checking for references to /build in /nix/store/whj441jm72g77rpdp0hxsgq00p90b281-libmateweather-1.20.1...
/nix/store/whj441jm72g77rpdp0hxsgq00p90b281-libmateweather-1.20.1
```
