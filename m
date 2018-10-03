From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [18.09] jackett: cherry-pick 0.10.250
Date: Wed, 03 Oct 2018 13:45:22 +0000
Message-ID: <47757.c426642971@nixpkgs.nixlore.dev>
In-Reply-To: <47757@nixpkgs.nixlore.dev>
References: <47757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47757#issuecomment-426642971
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47757&attempt_id=f39716c2-8f7e-41bb-8536-ca0c065b7a0d)

Attempted: jackett

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/hhb4pdccffjr1dwy4vg8l86gdgfa14r5-jackett-0.10.250/bin
patching script interpreter paths in /nix/store/hhb4pdccffjr1dwy4vg8l86gdgfa14r5-jackett-0.10.250
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
head: /nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
error writing 'standard output': Broken pipe
/nix/store/hhb4pdccffjr1dwy4vg8l86gdgfa14r5-jackett-0.10.250/share/jackett-0.10.250/install_service_macos: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/hhb4pdccffjr1dwy4vg8l86gdgfa14r5-jackett-0.10.250...
/nix/store/hhb4pdccffjr1dwy4vg8l86gdgfa14r5-jackett-0.10.250
```
