From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cedille: init at v1.0.0
Date: Sun, 14 Oct 2018 19:34:18 +0000
Message-ID: <48288.c429655324@nixpkgs.nixlore.dev>
In-Reply-To: <48288@nixpkgs.nixlore.dev>
References: <48288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48288#issuecomment-429655324
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48288&attempt_id=e2b1ff06-d55b-4869-a5a5-87912218dc76)

Attempted: agdaIowaStdlib, cedille

Partial log (click to expand)
```
agda  -v 0 sum-thms.agda
agda  -v 0 tree-test.agda
agda  -v 0 trie-thms.agda
agda  -v 0 vector-test.agda
agda  -v 0 vector-sort.agda
installing
post-installation fixup
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/fv8y6qwxywlljnca4yq8p490drl6shr0-agda-iowa-stdlib-1.4.0
error: build of '/nix/store/d2f78hp4z3ydysyhgpqg46iw5g88nbgx-cedille-1.0.0.drv' failed
```
