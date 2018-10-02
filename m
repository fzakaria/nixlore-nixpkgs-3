From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.10.198 -> 0.10.250
Date: Tue, 02 Oct 2018 10:28:47 +0000
Message-ID: <47652.c426225388@nixpkgs.nixlore.dev>
In-Reply-To: <47652@nixpkgs.nixlore.dev>
References: <47652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47652#issuecomment-426225388
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47652&attempt_id=360e28c2-deda-4d5d-bdd2-584e234adcbc)

Attempted: jackett

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/rzj8731i3cix7zh4dgdcc61pbfibwpas-jackett-0.10.250/bin
patching script interpreter paths in /nix/store/rzj8731i3cix7zh4dgdcc61pbfibwpas-jackett-0.10.250
/nix/store/rzj8731i3cix7zh4dgdcc61pbfibwpas-jackett-0.10.250/share/jackett-0.10.250/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
head: /nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
error writing 'standard output': Broken pipe
checking for references to /build in /nix/store/rzj8731i3cix7zh4dgdcc61pbfibwpas-jackett-0.10.250...
/nix/store/rzj8731i3cix7zh4dgdcc61pbfibwpas-jackett-0.10.250
```
