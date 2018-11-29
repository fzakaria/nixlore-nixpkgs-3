From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lit: 0.6.0 -> 0.7.0
Date: Thu, 29 Nov 2018 15:00:46 +0000
Message-ID: <51231.c442864504@nixpkgs.nixlore.dev>
In-Reply-To: <51231@nixpkgs.nixlore.dev>
References: <51231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51231#issuecomment-442864504
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51231&attempt_id=8ada5ee5-24f6-49fc-9bd0-109fdb246f6e)

Attempted: lit

Partial log (click to expand)
```
Successfully installed lit-0.7.0
/build/lit-0.7.0
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/a3kvhi4hx53fhby2c4jvpyr4m75w71cd-lit-0.7.0
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/a3kvhi4hx53fhby2c4jvpyr4m75w71cd-lit-0.7.0/lib  /nix/store/a3kvhi4hx53fhby2c4jvpyr4m75w71cd-lit-0.7.0/bin
patching script interpreter paths in /nix/store/a3kvhi4hx53fhby2c4jvpyr4m75w71cd-lit-0.7.0
checking for references to /build in /nix/store/a3kvhi4hx53fhby2c4jvpyr4m75w71cd-lit-0.7.0...
wrapping `/nix/store/a3kvhi4hx53fhby2c4jvpyr4m75w71cd-lit-0.7.0/bin/lit'...
/nix/store/a3kvhi4hx53fhby2c4jvpyr4m75w71cd-lit-0.7.0
```
