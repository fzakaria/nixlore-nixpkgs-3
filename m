From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vala: 0.34.17 -> 0.34.18, 0.36.13 -> 0.36.15, 0.38.9 -> 0.38.10, 0.40.6 -> 0.40.9
Date: Wed, 05 Sep 2018 10:10:52 +0000
Message-ID: <45743.c418676645@nixpkgs.nixlore.dev>
In-Reply-To: <45743@nixpkgs.nixlore.dev>
References: <45743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45743#issuecomment-418676645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45743&attempt_id=23fbe557-bf82-4612-9703-7cbc95fb5f62)

Attempted: vala_0_34, vala_0_36, vala_0_38

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/q7qrjgvyz3cnrwap40rq5dbb3cvc13z3-vala-0.38.10
/nix/store/q7qrjgvyz3cnrwap40rq5dbb3cvc13z3-vala-0.38.10/bin/vala-gen-introspect-0.38: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/q7qrjgvyz3cnrwap40rq5dbb3cvc13z3-vala-0.38.10...
shrinking RPATHs of ELF executables and libraries in /nix/store/xwk57408rw1c4pg5ab30w8py2g5bbx7a-vala-0.38.10-devdoc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/xwk57408rw1c4pg5ab30w8py2g5bbx7a-vala-0.38.10-devdoc
checking for references to /build in /nix/store/xwk57408rw1c4pg5ab30w8py2g5bbx7a-vala-0.38.10-devdoc...
/nix/store/rp12hcg27zi4wfc3118czs3z1xsjbf4y-vala-0.34.18
/nix/store/yyds6748ghl848zms8h691g5qnncv18f-vala-0.36.15
/nix/store/q7qrjgvyz3cnrwap40rq5dbb3cvc13z3-vala-0.38.10
```
