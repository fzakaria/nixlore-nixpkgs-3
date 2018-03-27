From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport: kmsxx: build with gcc6
Date: Tue, 27 Mar 2018 21:36:31 +0000
Message-ID: <37939.c376683940@nixpkgs.nixlore.dev>
In-Reply-To: <37939@nixpkgs.nixlore.dev>
References: <37939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37939#issuecomment-376683940
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37939&attempt_id=e9616afb-5182-44b6-b7b6-dbc2de572d8e)

Attempted: kmsxx

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0lvc657wbld4w2l9n1sn2afci0dwv3lk-kmsxx-2017-10-10
shrinking /nix/store/0lvc657wbld4w2l9n1sn2afci0dwv3lk-kmsxx-2017-10-10/bin/kmsprint
shrinking /nix/store/0lvc657wbld4w2l9n1sn2afci0dwv3lk-kmsxx-2017-10-10/bin/kmstest
shrinking /nix/store/0lvc657wbld4w2l9n1sn2afci0dwv3lk-kmsxx-2017-10-10/bin/fbtest
shrinking /nix/store/0lvc657wbld4w2l9n1sn2afci0dwv3lk-kmsxx-2017-10-10/lib/python2.7/site-packages/pykms/pykms.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/0lvc657wbld4w2l9n1sn2afci0dwv3lk-kmsxx-2017-10-10/lib  /nix/store/0lvc657wbld4w2l9n1sn2afci0dwv3lk-kmsxx-2017-10-10/bin
patching script interpreter paths in /nix/store/0lvc657wbld4w2l9n1sn2afci0dwv3lk-kmsxx-2017-10-10
checking for references to /build in /nix/store/0lvc657wbld4w2l9n1sn2afci0dwv3lk-kmsxx-2017-10-10...
/nix/store/0lvc657wbld4w2l9n1sn2afci0dwv3lk-kmsxx-2017-10-10
```
