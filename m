From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] z3: 4.7.1 -> 4.8.1
Date: Tue, 16 Oct 2018 18:09:34 +0000
Message-ID: <48579.c430340106@nixpkgs.nixlore.dev>
In-Reply-To: <48579@nixpkgs.nixlore.dev>
References: <48579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48579#issuecomment-430340106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48579&attempt_id=2774982a-33bb-47d4-8791-0f2e37450ea7)

Attempted: z3

Partial log (click to expand)
```
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/j06pawg0lim149jfdgh092skw2cwm0zm-z3-4.8.1-lib/lib
patching script interpreter paths in /nix/store/j06pawg0lim149jfdgh092skw2cwm0zm-z3-4.8.1-lib
/nix/store/j06pawg0lim149jfdgh092skw2cwm0zm-z3-4.8.1-lib/lib/libz3.dylib: fixing dylib
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/by1qrhabprm1pqf6j69rys6fqcx2q0mx-z3-4.8.1-dev
strip is /nix/store/53nysl8bqwxihwzs1pgwka20nf8mbvlp-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/y6q988r3fn8c5mjwy4i97h13k32037jx-z3-4.8.1-python/lib
patching script interpreter paths in /nix/store/y6q988r3fn8c5mjwy4i97h13k32037jx-z3-4.8.1-python
/nix/store/pbfw7bjf1ribwqllbmqikn0k8pcdqcbf-z3-4.8.1
```
