From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jackett: 0.9.41 -> 0.10.160
Date: Wed, 05 Sep 2018 20:44:01 +0000
Message-ID: <46114.c418874924@nixpkgs.nixlore.dev>
In-Reply-To: <46114@nixpkgs.nixlore.dev>
References: <46114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46114#issuecomment-418874924
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46114&attempt_id=3640d49d-a34f-4bf4-b69d-91a2f922db40)

Attempted: jackett

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/4pbzspqgwcm2jd0xkdg3x83falj4mzab-jackett-0.10.160/bin
patching script interpreter paths in /nix/store/4pbzspqgwcm2jd0xkdg3x83falj4mzab-jackett-0.10.160
/nix/store/4pbzspqgwcm2jd0xkdg3x83falj4mzab-jackett-0.10.160/share/jackett-0.10.160/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
head: error writing 'standard output': Broken pipe
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /build in /nix/store/4pbzspqgwcm2jd0xkdg3x83falj4mzab-jackett-0.10.160...
/nix/store/4pbzspqgwcm2jd0xkdg3x83falj4mzab-jackett-0.10.160
```
