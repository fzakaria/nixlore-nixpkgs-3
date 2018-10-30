From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Tue, 30 Oct 2018 13:16:28 +0000
Message-ID: <49158.c434296359@nixpkgs.nixlore.dev>
In-Reply-To: <49158@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#issuecomment-434296359
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49158&attempt_id=9cc9cac0-28e4-46b8-b629-244d85bf5ab7)

Attempted: doh-proxy

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/9m8jap0cbck9j7838i95cnr7vfk02dn9-doh-proxy-0.0.8
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9m8jap0cbck9j7838i95cnr7vfk02dn9-doh-proxy-0.0.8/lib  /nix/store/9m8jap0cbck9j7838i95cnr7vfk02dn9-doh-proxy-0.0.8/bin
patching script interpreter paths in /nix/store/9m8jap0cbck9j7838i95cnr7vfk02dn9-doh-proxy-0.0.8
checking for references to /build in /nix/store/9m8jap0cbck9j7838i95cnr7vfk02dn9-doh-proxy-0.0.8...
wrapping `/nix/store/9m8jap0cbck9j7838i95cnr7vfk02dn9-doh-proxy-0.0.8/bin/doh-stub'...
wrapping `/nix/store/9m8jap0cbck9j7838i95cnr7vfk02dn9-doh-proxy-0.0.8/bin/doh-proxy'...
wrapping `/nix/store/9m8jap0cbck9j7838i95cnr7vfk02dn9-doh-proxy-0.0.8/bin/doh-httpproxy'...
wrapping `/nix/store/9m8jap0cbck9j7838i95cnr7vfk02dn9-doh-proxy-0.0.8/bin/doh-client'...
/nix/store/9m8jap0cbck9j7838i95cnr7vfk02dn9-doh-proxy-0.0.8
```
