From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Elm 0.19
Date: Fri, 24 Aug 2018 08:43:38 +0000
Message-ID: <45448.c415694424@nixpkgs.nixlore.dev>
In-Reply-To: <45448@nixpkgs.nixlore.dev>
References: <45448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45448#issuecomment-415694424
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45448&attempt_id=71c6feb1-1e12-4938-bbfe-e71414320510)

Attempted: elmPackages.elm

Partial log (click to expand)
```
Warning: The directory
/nix/store/s6hh6j4pg6mdbvbvi0b0q01hqxkzfwcw-elm-0.19.0/bin is not in the
system search path.
post-installation fixup
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/s6hh6j4pg6mdbvbvi0b0q01hqxkzfwcw-elm-0.19.0/lib  /nix/store/s6hh6j4pg6mdbvbvi0b0q01hqxkzfwcw-elm-0.19.0/bin
patching script interpreter paths in /nix/store/s6hh6j4pg6mdbvbvi0b0q01hqxkzfwcw-elm-0.19.0
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/pymcfdb0rackcjm0m6a1p33nhxrdj2ab-elm-0.19.0-doc
/nix/store/s6hh6j4pg6mdbvbvi0b0q01hqxkzfwcw-elm-0.19.0
```
