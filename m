From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] heptio-ark: 0.9.4 -> 0.9.6
Date: Mon, 01 Oct 2018 19:41:10 +0000
Message-ID: <47609.c426036649@nixpkgs.nixlore.dev>
In-Reply-To: <47609@nixpkgs.nixlore.dev>
References: <47609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47609#issuecomment-426036649
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47609&attempt_id=c952b597-4547-470f-973c-5c2e5b28c0c9)

Attempted: heptio-ark

Partial log (click to expand)
```
shrinking /nix/store/88mj7yf10d40fh3bd80rv091bhi7pnfn-heptio-ark-0.9.6-bin/bin/ark
shrinking /nix/store/88mj7yf10d40fh3bd80rv091bhi7pnfn-heptio-ark-0.9.6-bin/bin/ark-restic-restore-helper
cannot find section .dynamic
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/88mj7yf10d40fh3bd80rv091bhi7pnfn-heptio-ark-0.9.6-bin/bin
patching script interpreter paths in /nix/store/88mj7yf10d40fh3bd80rv091bhi7pnfn-heptio-ark-0.9.6-bin
checking for references to /build in /nix/store/88mj7yf10d40fh3bd80rv091bhi7pnfn-heptio-ark-0.9.6-bin...
cannot find section .dynamic
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
/nix/store/88mj7yf10d40fh3bd80rv091bhi7pnfn-heptio-ark-0.9.6-bin
```
