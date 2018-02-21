From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gutenberg: init at 0.3.1
Date: Wed, 21 Feb 2018 17:01:38 +0000
Message-ID: <33975.c367396047@nixpkgs.nixlore.dev>
In-Reply-To: <33975@nixpkgs.nixlore.dev>
References: <33975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33975#issuecomment-367396047
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33975&attempt_id=4d84562c-4ef2-49d5-9670-7c6410b05aca)

Partial log (click to expand)
```
cp: -r not specified; omitting directory 'target/release/build'
cp: -r not specified; omitting directory 'target/release/deps'
cp: -r not specified; omitting directory 'target/release/examples'
cp: -r not specified; omitting directory 'target/release/incremental'
cp: -r not specified; omitting directory 'target/release/native'
post-installation fixup
strip is /nix/store/v8ifq0hapblpr2z0hx4wvwg02w4aczqy-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/2ibp5ybsf4iwmcb4fk17ajpkvna6q0hc-gutenberg-0.3.0/bin
patching script interpreter paths in /nix/store/2ibp5ybsf4iwmcb4fk17ajpkvna6q0hc-gutenberg-0.3.0
/nix/store/2ibp5ybsf4iwmcb4fk17ajpkvna6q0hc-gutenberg-0.3.0
```
