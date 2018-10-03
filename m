From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.09] jackett: cherry-pick 0.10.250
Date: Wed, 03 Oct 2018 13:44:35 +0000
Message-ID: <47757.c426642722@nixpkgs.nixlore.dev>
In-Reply-To: <47757@nixpkgs.nixlore.dev>
References: <47757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47757#issuecomment-426642722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47757&attempt_id=e3a5ac07-84c1-482a-b5de-043f14b5777d)

Attempted: jackett

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/df6k4mgdjxciy0f637lryp7c9ln7n1m3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/xn7i1wccflz4r4i7zgp4k3v3jmhvvmvx-jackett-0.10.250/bin
patching script interpreter paths in /nix/store/xn7i1wccflz4r4i7zgp4k3v3jmhvvmvx-jackett-0.10.250
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/xn7i1wccflz4r4i7zgp4k3v3jmhvvmvx-jackett-0.10.250/share/jackett-0.10.250/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/xn7i1wccflz4r4i7zgp4k3v3jmhvvmvx-jackett-0.10.250
```
