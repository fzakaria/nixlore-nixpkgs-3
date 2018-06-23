From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: disable default CA bundle
Date: Sat, 23 Jun 2018 10:35:44 +0000
Message-ID: <42415.c399663736@nixpkgs.nixlore.dev>
In-Reply-To: <42415@nixpkgs.nixlore.dev>
References: <42415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42415#issuecomment-399663736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42415&attempt_id=c23f6a43-da0a-4308-8687-4203574e9da7)

Attempted: curl

Partial log (click to expand)
```
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/g186ykbb7ysy47qgw8k30bb1xpj6lrm7-curl-7.60.0/lib
patching script interpreter paths in /nix/store/g186ykbb7ysy47qgw8k30bb1xpj6lrm7-curl-7.60.0
gzipping man pages under /nix/store/mwy8hcz1ii80ikvj9mlkqfhbcvjdp5kw-curl-7.60.0-man/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/mwy8hcz1ii80ikvj9mlkqfhbcvjdp5kw-curl-7.60.0-man
gzipping man pages under /nix/store/mhyamd9z7pfg4laj43c8hw86jjzf1a7f-curl-7.60.0-devdoc/share/man/
strip is /nix/store/7ddbq63v97nk8gkbf7gcsfmby37h6gbl-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/mhyamd9z7pfg4laj43c8hw86jjzf1a7f-curl-7.60.0-devdoc
/nix/store/i1d7w2apzaqgadapm33ll9l08zqpzqq0-curl-7.60.0-bin
```
