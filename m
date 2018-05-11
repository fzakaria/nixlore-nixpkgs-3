From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.8.929 -> 0.8.953
Date: Fri, 11 May 2018 13:53:26 +0000
Message-ID: <40349.c388370332@nixpkgs.nixlore.dev>
In-Reply-To: <40349@nixpkgs.nixlore.dev>
References: <40349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40349#issuecomment-388370332
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40349&attempt_id=8842d042-3a2e-4235-9bd5-f0eb3f141459)

Attempted: jackett

Partial log (click to expand)
```
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n7k1adzjashxif5k4m84ywij7bh2ck14-jackett-0.8.953/bin
patching script interpreter paths in /nix/store/n7k1adzjashxif5k4m84ywij7bh2ck14-jackett-0.8.953
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
head: error writing 'standard output': Broken pipe
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/n7k1adzjashxif5k4m84ywij7bh2ck14-jackett-0.8.953/share/jackett-0.8.953/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/n7k1adzjashxif5k4m84ywij7bh2ck14-jackett-0.8.953...
/nix/store/n7k1adzjashxif5k4m84ywij7bh2ck14-jackett-0.8.953
```
