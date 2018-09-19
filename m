From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mr: 1.20170129 -> 1.20180726
Date: Wed, 19 Sep 2018 14:00:57 +0000
Message-ID: <46887.c422815321@nixpkgs.nixlore.dev>
In-Reply-To: <46887@nixpkgs.nixlore.dev>
References: <46887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46887#issuecomment-422815321
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46887&attempt_id=5551e3ba-8102-476f-958c-c18962c532be)

Attempted: mr

Partial log (click to expand)
```
install -m0644 webcheckout.1 /nix/store/cd5v7hf6l36hl3crjdx62fvggdrrfcwn-mr-1.20180726/share/man/man1/
install -m0644 lib/* /nix/store/cd5v7hf6l36hl3crjdx62fvggdrrfcwn-mr-1.20180726/share/mr/
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cd5v7hf6l36hl3crjdx62fvggdrrfcwn-mr-1.20180726
gzipping man pages under /nix/store/cd5v7hf6l36hl3crjdx62fvggdrrfcwn-mr-1.20180726/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cd5v7hf6l36hl3crjdx62fvggdrrfcwn-mr-1.20180726/bin
patching script interpreter paths in /nix/store/cd5v7hf6l36hl3crjdx62fvggdrrfcwn-mr-1.20180726
checking for references to /build in /nix/store/cd5v7hf6l36hl3crjdx62fvggdrrfcwn-mr-1.20180726...
/nix/store/cd5v7hf6l36hl3crjdx62fvggdrrfcwn-mr-1.20180726
```
