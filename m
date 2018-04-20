From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.823 -> 0.8.886
Date: Fri, 20 Apr 2018 11:16:00 +0000
Message-ID: <39220.c383065110@nixpkgs.nixlore.dev>
In-Reply-To: <39220@nixpkgs.nixlore.dev>
References: <39220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39220#issuecomment-383065110
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39220&attempt_id=96b497b1-2ef3-42f2-9a70-25ef949aca1f)

Attempted: jackett

Partial log (click to expand)
```
installing
post-installation fixup
strip is /nix/store/kdff2gim6417493yha769kh00n63lnrw-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/vd2gf342w66dvyaw9naxmbzcsnbi1282-jackett-0.8.886/bin
patching script interpreter paths in /nix/store/vd2gf342w66dvyaw9naxmbzcsnbi1282-jackett-0.8.886
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/vd2gf342w66dvyaw9naxmbzcsnbi1282-jackett-0.8.886/share/jackett-0.8.886/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/vd2gf342w66dvyaw9naxmbzcsnbi1282-jackett-0.8.886
```
