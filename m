From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.9.1 -> 0.9.41
Date: Fri, 17 Aug 2018 08:02:12 +0000
Message-ID: <45209.c413789659@nixpkgs.nixlore.dev>
In-Reply-To: <45209@nixpkgs.nixlore.dev>
References: <45209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45209#issuecomment-413789659
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45209&attempt_id=a0bf1ad2-5a61-4d3e-8244-9d3df07a699f)

Attempted: jackett

Partial log (click to expand)
```
strip is /nix/store/gpc2wld1s0c6qzx9326cwn1wcx29xzsj-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/l4wbpraljdz0bz0rff018bbm3vmsv1dd-jackett-0.9.41/bin
patching script interpreter paths in /nix/store/l4wbpraljdz0bz0rff018bbm3vmsv1dd-jackett-0.9.41
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
head: error writing 'standard output': Broken pipe
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/l4wbpraljdz0bz0rff018bbm3vmsv1dd-jackett-0.9.41/share/jackett-0.9.41/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/56nrxy58wbhvs2sy3rir1jqa68p0kkm5-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/l4wbpraljdz0bz0rff018bbm3vmsv1dd-jackett-0.9.41...
/nix/store/l4wbpraljdz0bz0rff018bbm3vmsv1dd-jackett-0.9.41
```
