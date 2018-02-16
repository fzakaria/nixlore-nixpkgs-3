From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] caprice32 : init at unstable-2018-02-10
Date: Fri, 16 Feb 2018 19:15:57 +0000
Message-ID: <35008.c366331902@nixpkgs.nixlore.dev>
In-Reply-To: <35008@nixpkgs.nixlore.dev>
References: <35008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35008#issuecomment-366331902
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35008&attempt_id=e9993502-8b29-4cdc-8723-d50e61de9bdd)

Partial log (click to expand)
```
cp -r resources rom /nix/store/rx3h3j2g03yf2b6jyx4b26dg7vaijyb6-caprice32-20180210-53de695//share/caprice32
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/rx3h3j2g03yf2b6jyx4b26dg7vaijyb6-caprice32-20180210-53de695
shrinking /nix/store/rx3h3j2g03yf2b6jyx4b26dg7vaijyb6-caprice32-20180210-53de695/bin/cap32
gzipping man pages under /nix/store/rx3h3j2g03yf2b6jyx4b26dg7vaijyb6-caprice32-20180210-53de695/share/man/
strip is /nix/store/adidfx4pa7vmvby0gjqqmiwg2x49yr27-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/rx3h3j2g03yf2b6jyx4b26dg7vaijyb6-caprice32-20180210-53de695/bin
patching script interpreter paths in /nix/store/rx3h3j2g03yf2b6jyx4b26dg7vaijyb6-caprice32-20180210-53de695
checking for references to /build in /nix/store/rx3h3j2g03yf2b6jyx4b26dg7vaijyb6-caprice32-20180210-53de695...
/nix/store/rx3h3j2g03yf2b6jyx4b26dg7vaijyb6-caprice32-20180210-53de695
```
