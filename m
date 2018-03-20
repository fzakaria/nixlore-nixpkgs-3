From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gst_all_1.gst-validate: 1.12.3 -> 1.12.4
Date: Tue, 20 Mar 2018 11:54:46 +0000
Message-ID: <37436.c374570783@nixpkgs.nixlore.dev>
In-Reply-To: <37436@nixpkgs.nixlore.dev>
References: <37436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37436#issuecomment-374570783
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37436&attempt_id=af29e050-ff9a-4c13-b8cf-3ff7008dfcb1)

Attempted: gst_all_1.gst-validate

Partial log (click to expand)
```
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/cynbz33j38g3mf8gan66x7zsrsf06mv0-gst-validate-1.12.4/lib  /nix/store/cynbz33j38g3mf8gan66x7zsrsf06mv0-gst-validate-1.12.4/bin
patching script interpreter paths in /nix/store/cynbz33j38g3mf8gan66x7zsrsf06mv0-gst-validate-1.12.4
checking for references to /build in /nix/store/cynbz33j38g3mf8gan66x7zsrsf06mv0-gst-validate-1.12.4...
shrinking RPATHs of ELF executables and libraries in /nix/store/hviranvlz6i2fav227lh9sr04j8cgwwd-gst-validate-1.12.4-dev
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/hviranvlz6i2fav227lh9sr04j8cgwwd-gst-validate-1.12.4-dev/lib
patching script interpreter paths in /nix/store/hviranvlz6i2fav227lh9sr04j8cgwwd-gst-validate-1.12.4-dev
checking for references to /build in /nix/store/hviranvlz6i2fav227lh9sr04j8cgwwd-gst-validate-1.12.4-dev...
/nix/store/cynbz33j38g3mf8gan66x7zsrsf06mv0-gst-validate-1.12.4
```
