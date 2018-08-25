From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Elm 0.19
Date: Sat, 25 Aug 2018 11:05:13 +0000
Message-ID: <45448.c415961631@nixpkgs.nixlore.dev>
In-Reply-To: <45448@nixpkgs.nixlore.dev>
References: <45448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45448#issuecomment-415961631
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45448&attempt_id=d2a34e3f-1984-4715-8ad2-c1e64d250a9c)

Attempted: elmPackages

Partial log (click to expand)
```
/nix/store/7jk8jpwq30idagb6an08wl1pp0ywspy1-elm-0.19.0/bin is not in the
system search path.
post-installation fixup
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/7jk8jpwq30idagb6an08wl1pp0ywspy1-elm-0.19.0/lib  /nix/store/7jk8jpwq30idagb6an08wl1pp0ywspy1-elm-0.19.0/bin
patching script interpreter paths in /nix/store/7jk8jpwq30idagb6an08wl1pp0ywspy1-elm-0.19.0
strip is /nix/store/vvbmqsh5ikrxkiwj71dwfbzcwf4bfav8-cctools-binutils-darwin/bin/strip
patching script interpreter paths in /nix/store/jzlh6cwkhxckkqw2f5whaqvvdc5a2nfa-elm-0.19.0-doc
/nix/store/7jk8jpwq30idagb6an08wl1pp0ywspy1-elm-0.19.0
/nix/store/cnngd97hdn8mqlv56rvhcgjarv28svkr-elm-format-0.8.0
```
