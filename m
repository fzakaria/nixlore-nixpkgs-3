From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Mon, 29 Oct 2018 12:45:26 +0000
Message-ID: <49158.c433896357@nixpkgs.nixlore.dev>
In-Reply-To: <49158@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#issuecomment-433896357
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49158&attempt_id=738878e0-c479-4b8d-9d42-e7a00d7eba82)

Attempted: doh-proxy

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/2rvw8kr92s4175rarbrqxmc904p799m4-python3.6-doh-proxy-0.0.8
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/2rvw8kr92s4175rarbrqxmc904p799m4-python3.6-doh-proxy-0.0.8/lib  /nix/store/2rvw8kr92s4175rarbrqxmc904p799m4-python3.6-doh-proxy-0.0.8/bin
patching script interpreter paths in /nix/store/2rvw8kr92s4175rarbrqxmc904p799m4-python3.6-doh-proxy-0.0.8
checking for references to /build in /nix/store/2rvw8kr92s4175rarbrqxmc904p799m4-python3.6-doh-proxy-0.0.8...
wrapping `/nix/store/2rvw8kr92s4175rarbrqxmc904p799m4-python3.6-doh-proxy-0.0.8/bin/doh-stub'...
wrapping `/nix/store/2rvw8kr92s4175rarbrqxmc904p799m4-python3.6-doh-proxy-0.0.8/bin/doh-proxy'...
wrapping `/nix/store/2rvw8kr92s4175rarbrqxmc904p799m4-python3.6-doh-proxy-0.0.8/bin/doh-httpproxy'...
wrapping `/nix/store/2rvw8kr92s4175rarbrqxmc904p799m4-python3.6-doh-proxy-0.0.8/bin/doh-client'...
/nix/store/2rvw8kr92s4175rarbrqxmc904p799m4-python3.6-doh-proxy-0.0.8
```
