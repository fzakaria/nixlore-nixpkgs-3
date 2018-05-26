From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ponyc: 0.21.3 -> 0.22.1
Date: Sat, 26 May 2018 18:30:43 +0000
Message-ID: <41107.c392279435@nixpkgs.nixlore.dev>
In-Reply-To: <41107@nixpkgs.nixlore.dev>
References: <41107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41107#issuecomment-392279435
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41107&attempt_id=161e3cc8-ad96-42d2-8a79-ccb1f7300cac)

Attempted: ponyc

Partial log (click to expand)
```
Writing ./examples.o
Linking ./examples1
All examples compile!
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jyclkpbxwr4sbva5gichjn0vrjhx89hv-ponyc-0.22.1
shrinking /nix/store/jyclkpbxwr4sbva5gichjn0vrjhx89hv-ponyc-0.22.1/lib/pony/0.22.1/bin/ponyc
patching script interpreter paths in /nix/store/jyclkpbxwr4sbva5gichjn0vrjhx89hv-ponyc-0.22.1
checking for references to /build in /nix/store/jyclkpbxwr4sbva5gichjn0vrjhx89hv-ponyc-0.22.1...
/nix/store/jyclkpbxwr4sbva5gichjn0vrjhx89hv-ponyc-0.22.1
```
