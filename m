From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomuks: 2018-05-14 -> 2018-7-10
Date: Tue, 10 Jul 2018 10:19:14 +0000
Message-ID: <43277.c403774073@nixpkgs.nixlore.dev>
In-Reply-To: <43277@nixpkgs.nixlore.dev>
References: <43277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43277#issuecomment-403774073
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43277&attempt_id=c2d05af8-5c72-4a87-8cd0-864f61c8a3c4)

Attempted: gomuks

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/y3xshh5qzib0gi90n62vyawdq77wzkav-gomuks-2018-07-10
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/y3xshh5qzib0gi90n62vyawdq77wzkav-gomuks-2018-07-10
/nix/store/y3xshh5qzib0gi90n62vyawdq77wzkav-gomuks-2018-07-10/share/go/src/maunium.net/go/gomuks/scripts/lint: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/y3xshh5qzib0gi90n62vyawdq77wzkav-gomuks-2018-07-10/share/go/src/maunium.net/go/gomuks/scripts/build: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/y3xshh5qzib0gi90n62vyawdq77wzkav-gomuks-2018-07-10/share/go/src/maunium.net/go/gomuks/scripts/ci: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/y3xshh5qzib0gi90n62vyawdq77wzkav-gomuks-2018-07-10/share/go/src/maunium.net/go/gomuks/scripts/package: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
/nix/store/y3xshh5qzib0gi90n62vyawdq77wzkav-gomuks-2018-07-10/share/go/src/maunium.net/go/gomuks/scripts/coverage: interpreter directive changed from "/bin/bash" to "/nix/store/8zkg9ac4s4alzyf4a8kfrig1j73z66dw-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/y3xshh5qzib0gi90n62vyawdq77wzkav-gomuks-2018-07-10...
/nix/store/xm9bdlxqsb9f5vkj2xqhk6ihl8489mfj-gomuks-2018-07-10-bin
```
