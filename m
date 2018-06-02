From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeronet: init at 0.6.2
Date: Sat, 02 Jun 2018 08:56:10 +0000
Message-ID: <40883.c394071413@nixpkgs.nixlore.dev>
In-Reply-To: <40883@nixpkgs.nixlore.dev>
References: <40883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40883#issuecomment-394071413
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40883&attempt_id=c5f9218e-8d9b-4045-b693-b12978a31d44)

Attempted: zeronet

Partial log (click to expand)
```
Compiling ./update.py ...
Compiling ./zeronet.py ...
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/hblz98pxggh1w63n2ig1wvd7xsl3a1xi-zeronet-0.6.2
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/hblz98pxggh1w63n2ig1wvd7xsl3a1xi-zeronet-0.6.2
/nix/store/hblz98pxggh1w63n2ig1wvd7xsl3a1xi-zeronet-0.6.2/share/zeronet.py: interpreter directive changed from "/usr/bin/env python2.7" to "/nix/store/1xkxxrd2sd8q78icm687ac8si9miak45-python-2.7.15/bin/python2.7"
checking for references to /build in /nix/store/hblz98pxggh1w63n2ig1wvd7xsl3a1xi-zeronet-0.6.2...
/nix/store/hblz98pxggh1w63n2ig1wvd7xsl3a1xi-zeronet-0.6.2
```
