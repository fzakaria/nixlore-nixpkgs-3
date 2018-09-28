From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.term-rewriting: doJailbreak and dontCheck
Date: Fri, 28 Sep 2018 08:44:45 +0000
Message-ID: <47456.c425366728@nixpkgs.nixlore.dev>
In-Reply-To: <47456@nixpkgs.nixlore.dev>
References: <47456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47456#issuecomment-425366728
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47456&attempt_id=3edb5bf0-d4b4-47ec-b1c7-7e67b8656342)

Attempted: haskellPackages.term-rewriting

Partial log (click to expand)
```
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/n13zcwahzvpw4vdinbihlwd3haf08d3q-term-rewriting-0.2.1.1/lib
patching script interpreter paths in /nix/store/n13zcwahzvpw4vdinbihlwd3haf08d3q-term-rewriting-0.2.1.1
checking for references to /build in /nix/store/n13zcwahzvpw4vdinbihlwd3haf08d3q-term-rewriting-0.2.1.1...
wrong ELF type
shrinking RPATHs of ELF executables and libraries in /nix/store/glrn21q59ibwfa10azn9r2n1a399syr5-term-rewriting-0.2.1.1-doc
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/glrn21q59ibwfa10azn9r2n1a399syr5-term-rewriting-0.2.1.1-doc
checking for references to /build in /nix/store/glrn21q59ibwfa10azn9r2n1a399syr5-term-rewriting-0.2.1.1-doc...
/nix/store/n13zcwahzvpw4vdinbihlwd3haf08d3q-term-rewriting-0.2.1.1
```
