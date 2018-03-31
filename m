From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nspr: 4.18 -> 4.19
Date: Sat, 31 Mar 2018 09:54:59 +0000
Message-ID: <38199.c377681325@nixpkgs.nixlore.dev>
In-Reply-To: <38199@nixpkgs.nixlore.dev>
References: <38199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38199#issuecomment-377681325
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38199&attempt_id=289e2dcb-4f72-4670-b3ea-3239a6c8707c)

Attempted: nspr

Partial log (click to expand)
```
/nix/store/d23j0nqzca8xhjgpwk6sprg3yb5p952m-nspr-4.19/lib/libplc4.dylib: fixing dylib
/nix/store/d23j0nqzca8xhjgpwk6sprg3yb5p952m-nspr-4.19/lib/libplds4.dylib: fixing dylib
/nix/store/d23j0nqzca8xhjgpwk6sprg3yb5p952m-nspr-4.19/lib/libnspr4.dylib: fixing dylib
/nix/store/d23j0nqzca8xhjgpwk6sprg3yb5p952m-nspr-4.19/lib/libplc4.dylib: fixing dylib
/nix/store/d23j0nqzca8xhjgpwk6sprg3yb5p952m-nspr-4.19/lib/libplds4.dylib: fixing dylib
strip is /nix/store/0fzpxnsanc02i4jsb1yhchjp4p62b2n3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5qj2jzrranjsivp6sv166132k9wb2zn1-nspr-4.19-dev/lib  /nix/store/5qj2jzrranjsivp6sv166132k9wb2zn1-nspr-4.19-dev/bin
patching script interpreter paths in /nix/store/5qj2jzrranjsivp6sv166132k9wb2zn1-nspr-4.19-dev
/nix/store/5qj2jzrranjsivp6sv166132k9wb2zn1-nspr-4.19-dev/bin/nspr-config: interpreter directive changed from "/bin/sh" to "/nix/store/x030a63qdilnv02pkivfjg44pdxsh5km-bash-4.4-p19/bin/sh"
/nix/store/d23j0nqzca8xhjgpwk6sprg3yb5p952m-nspr-4.19
```
