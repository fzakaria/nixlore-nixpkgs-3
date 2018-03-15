From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] profile-cleaner: 2.36 -> 2.37
Date: Thu, 15 Mar 2018 09:19:47 +0000
Message-ID: <37083.c373310857@nixpkgs.nixlore.dev>
In-Reply-To: <37083@nixpkgs.nixlore.dev>
References: <37083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37083#issuecomment-373310857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37083&attempt_id=95a78399-8d60-4335-9b26-ad2f3a57d22b)

Attempted: profile-cleaner

Partial log (click to expand)
```
ln -s pc.1.gz "/nix/store/g23wq2x8l7krz1jl3qgsm4qdjp1sfbk6-profile-cleaner-2.37""/share/man/man1/profile-cleaner.1.gz"
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g23wq2x8l7krz1jl3qgsm4qdjp1sfbk6-profile-cleaner-2.37
gzipping man pages under /nix/store/g23wq2x8l7krz1jl3qgsm4qdjp1sfbk6-profile-cleaner-2.37/share/man/
strip is /nix/store/lvx1acn1ig1j2km8jds5x3ggh3f2wa8v-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g23wq2x8l7krz1jl3qgsm4qdjp1sfbk6-profile-cleaner-2.37/bin
patching script interpreter paths in /nix/store/g23wq2x8l7krz1jl3qgsm4qdjp1sfbk6-profile-cleaner-2.37
/nix/store/g23wq2x8l7krz1jl3qgsm4qdjp1sfbk6-profile-cleaner-2.37/bin/.profile-cleaner-wrapped: interpreter directive changed from "/bin/bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/g23wq2x8l7krz1jl3qgsm4qdjp1sfbk6-profile-cleaner-2.37...
/nix/store/g23wq2x8l7krz1jl3qgsm4qdjp1sfbk6-profile-cleaner-2.37
```
