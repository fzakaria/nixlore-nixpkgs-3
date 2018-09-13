From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grafana: 5.2.3 -> 5.2.4 (backport 18.09)
Date: Thu, 13 Sep 2018 17:56:16 +0000
Message-ID: <46618.c421096188@nixpkgs.nixlore.dev>
In-Reply-To: <46618@nixpkgs.nixlore.dev>
References: <46618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46618#issuecomment-421096188
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46618&attempt_id=e0c4c7ee-27c8-407e-a55a-b3abca54fef9)

Attempted: grafana

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/jjylgk8nvibz7kxgrqb6v40r5569fs38-grafana-5.2.4-bin
shrinking /nix/store/jjylgk8nvibz7kxgrqb6v40r5569fs38-grafana-5.2.4-bin/bin/grafana-cli
shrinking /nix/store/jjylgk8nvibz7kxgrqb6v40r5569fs38-grafana-5.2.4-bin/bin/build
shrinking /nix/store/jjylgk8nvibz7kxgrqb6v40r5569fs38-grafana-5.2.4-bin/bin/grafana-server
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/jjylgk8nvibz7kxgrqb6v40r5569fs38-grafana-5.2.4-bin/bin
patching script interpreter paths in /nix/store/jjylgk8nvibz7kxgrqb6v40r5569fs38-grafana-5.2.4-bin
checking for references to /build in /nix/store/jjylgk8nvibz7kxgrqb6v40r5569fs38-grafana-5.2.4-bin...
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
```
