From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termbox: init at 1.1.2
Date: Fri, 12 Oct 2018 14:07:46 +0000
Message-ID: <48261.c429338222@nixpkgs.nixlore.dev>
In-Reply-To: <48261@nixpkgs.nixlore.dev>
References: <48261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48261#issuecomment-429338222
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48261&attempt_id=6f3ef4de-0158-425a-970e-a665fa19a795)

Attempted: termbox

Partial log (click to expand)
```
+ symlink /nix/store/qih1c81mabmfvdfj0aqzvrgw2ncih40v-termbox-1.1.2/nix/store/qih1c81mabmfvdfj0aqzvrgw2ncih40v-termbox-1.1.2/lib/libtermbox.so (to libtermbox.so.1.0.0)
Waf: Leaving directory `/build/source/build'
'install' finished successfully (0.043s)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/qih1c81mabmfvdfj0aqzvrgw2ncih40v-termbox-1.1.2
shrinking /nix/store/qih1c81mabmfvdfj0aqzvrgw2ncih40v-termbox-1.1.2/nix/store/qih1c81mabmfvdfj0aqzvrgw2ncih40v-termbox-1.1.2/lib/libtermbox.so.1.0.0
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/qih1c81mabmfvdfj0aqzvrgw2ncih40v-termbox-1.1.2
checking for references to /build in /nix/store/qih1c81mabmfvdfj0aqzvrgw2ncih40v-termbox-1.1.2...
/nix/store/qih1c81mabmfvdfj0aqzvrgw2ncih40v-termbox-1.1.2
```
