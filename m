From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smtube: 18.1.0 -> 18.3.0
Date: Tue, 10 Apr 2018 20:27:32 +0000
Message-ID: <38700.c380235665@nixpkgs.nixlore.dev>
In-Reply-To: <38700@nixpkgs.nixlore.dev>
References: <38700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38700#issuecomment-380235665
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38700&attempt_id=335a5373-0e8a-4d23-94de-c1c7bbff4550)

Attempted: smtube

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/fa4la3vrrqs99bp4lf9vkp3vxknrkyh4-smtube-18.3.0
shrinking /nix/store/fa4la3vrrqs99bp4lf9vkp3vxknrkyh4-smtube-18.3.0/bin/smtube
strip is /nix/store/3zq400fri5dv7d30lpxlqm2v9y1iis6j-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/fa4la3vrrqs99bp4lf9vkp3vxknrkyh4-smtube-18.3.0/bin
patching script interpreter paths in /nix/store/fa4la3vrrqs99bp4lf9vkp3vxknrkyh4-smtube-18.3.0
checking for references to /build in /nix/store/fa4la3vrrqs99bp4lf9vkp3vxknrkyh4-smtube-18.3.0...
postPatchMkspecs
postPatchMkspecs
/nix/store/fa4la3vrrqs99bp4lf9vkp3vxknrkyh4-smtube-18.3.0
```
