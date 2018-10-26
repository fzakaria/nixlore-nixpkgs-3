From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kind: init at 2ae73f8e
Date: Fri, 26 Oct 2018 21:17:23 +0000
Message-ID: <47967.c433546109@nixpkgs.nixlore.dev>
In-Reply-To: <47967@nixpkgs.nixlore.dev>
References: <47967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47967#issuecomment-433546109
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47967&attempt_id=32320b51-625d-42a0-bd06-4b9ee91fb9fe)

Attempted: kind

Partial log (click to expand)
```
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/cxd3zkaybd5rgrjp4hlbya493jd1v7dm-kind-2018-10-03-2ae73f8-bin
shrinking /nix/store/cxd3zkaybd5rgrjp4hlbya493jd1v7dm-kind-2018-10-03-2ae73f8-bin/bin/kind
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/cxd3zkaybd5rgrjp4hlbya493jd1v7dm-kind-2018-10-03-2ae73f8-bin/bin
patching script interpreter paths in /nix/store/cxd3zkaybd5rgrjp4hlbya493jd1v7dm-kind-2018-10-03-2ae73f8-bin
checking for references to /build in /nix/store/cxd3zkaybd5rgrjp4hlbya493jd1v7dm-kind-2018-10-03-2ae73f8-bin...
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
/nix/store/cxd3zkaybd5rgrjp4hlbya493jd1v7dm-kind-2018-10-03-2ae73f8-bin
```
