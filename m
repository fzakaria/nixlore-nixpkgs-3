From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flow: 0.75.0 -> 0.76.0
Date: Wed, 11 Jul 2018 12:37:24 +0000
Message-ID: <43347.c404153694@nixpkgs.nixlore.dev>
In-Reply-To: <43347@nixpkgs.nixlore.dev>
References: <43347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43347#issuecomment-404153694
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43347&attempt_id=41586e0b-d5d5-49ad-b44e-b98e97d26061)

Attempted: flow

Partial log (click to expand)
```
cp _build/src/flow.native bin/flow
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jd1kdf2cj0l2rnvjghg26mpkackkq9pl-flow-0.76.0
shrinking /nix/store/jd1kdf2cj0l2rnvjghg26mpkackkq9pl-flow-0.76.0/bin/flow
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jd1kdf2cj0l2rnvjghg26mpkackkq9pl-flow-0.76.0/bin 
patching script interpreter paths in /nix/store/jd1kdf2cj0l2rnvjghg26mpkackkq9pl-flow-0.76.0
checking for references to /tmp/nix-build-flow-0.76.0.drv-0 in /nix/store/jd1kdf2cj0l2rnvjghg26mpkackkq9pl-flow-0.76.0...
/nix/store/jd1kdf2cj0l2rnvjghg26mpkackkq9pl-flow-0.76.0
```
