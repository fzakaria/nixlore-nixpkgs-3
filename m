From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.23.10 -> 0.23.11
Date: Wed, 30 May 2018 23:57:41 +0000
Message-ID: <41271.c393356584@nixpkgs.nixlore.dev>
In-Reply-To: <41271@nixpkgs.nixlore.dev>
References: <41271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41271#issuecomment-393356584
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41271&attempt_id=d273595c-5ff0-4378-a164-cb767238b134)

Attempted: p11-kit

Partial log (click to expand)
```
/nix/store/4afq75sbnpgs5vhq6gi0wd4blnz5p1gm-p11-kit-0.23.11/libexec/p11-kit/trust-extract-compat: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/4afq75sbnpgs5vhq6gi0wd4blnz5p1gm-p11-kit-0.23.11...
shrinking RPATHs of ELF executables and libraries in /nix/store/czzmip2q884v0czg7dymq45yxbz5gna3-p11-kit-0.23.11-dev
shrinking /nix/store/czzmip2q884v0czg7dymq45yxbz5gna3-p11-kit-0.23.11-dev/bin/trust
shrinking /nix/store/czzmip2q884v0czg7dymq45yxbz5gna3-p11-kit-0.23.11-dev/bin/p11-kit
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/czzmip2q884v0czg7dymq45yxbz5gna3-p11-kit-0.23.11-dev/lib  /nix/store/czzmip2q884v0czg7dymq45yxbz5gna3-p11-kit-0.23.11-dev/bin
patching script interpreter paths in /nix/store/czzmip2q884v0czg7dymq45yxbz5gna3-p11-kit-0.23.11-dev
checking for references to /build in /nix/store/czzmip2q884v0czg7dymq45yxbz5gna3-p11-kit-0.23.11-dev...
/nix/store/4afq75sbnpgs5vhq6gi0wd4blnz5p1gm-p11-kit-0.23.11
```
