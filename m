From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.10.198 -> 0.10.250
Date: Tue, 02 Oct 2018 10:29:20 +0000
Message-ID: <47652.c426225529@nixpkgs.nixlore.dev>
In-Reply-To: <47652@nixpkgs.nixlore.dev>
References: <47652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47652#issuecomment-426225529
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47652&attempt_id=22aa5964-0d70-4064-9533-6a69f505df82)

Attempted: jackett

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/4w56qihlrddav67p7d1vy5qkyayaqw11-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/br7az83fdkla174hd2mfdzw6z69hhk1i-jackett-0.10.250/bin
patching script interpreter paths in /nix/store/br7az83fdkla174hd2mfdzw6z69hhk1i-jackett-0.10.250
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/br7az83fdkla174hd2mfdzw6z69hhk1i-jackett-0.10.250/share/jackett-0.10.250/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/z2pc6bbx9d1mwwahnds31a7nlvjbi9zr-bash-4.4-p23/bin/bash"
/nix/store/br7az83fdkla174hd2mfdzw6z69hhk1i-jackett-0.10.250
```
