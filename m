From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libcap_ng: 0.7.8 -> 0.7.9
Date: Tue, 20 Mar 2018 18:17:01 +0000
Message-ID: <37470.c374703594@nixpkgs.nixlore.dev>
In-Reply-To: <37470@nixpkgs.nixlore.dev>
References: <37470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37470#issuecomment-374703594
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37470&attempt_id=79537101-ddbb-41b7-84d6-c4739bc23b95)

Attempted: libcap_ng

Partial log (click to expand)
```
shrinking /nix/store/iz2j9crd11ilj97lmz6q3jggrbqwc4bb-libcap-ng-0.7.9/bin/filecap
shrinking /nix/store/iz2j9crd11ilj97lmz6q3jggrbqwc4bb-libcap-ng-0.7.9/bin/netcap
shrinking /nix/store/iz2j9crd11ilj97lmz6q3jggrbqwc4bb-libcap-ng-0.7.9/bin/pscap
shrinking /nix/store/iz2j9crd11ilj97lmz6q3jggrbqwc4bb-libcap-ng-0.7.9/lib/libcap-ng.so.0.0.0
gzipping man pages under /nix/store/iz2j9crd11ilj97lmz6q3jggrbqwc4bb-libcap-ng-0.7.9/share/man/
strip is /nix/store/ijmisi52n5wbwybg5ldysa6af01zy5dl-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/iz2j9crd11ilj97lmz6q3jggrbqwc4bb-libcap-ng-0.7.9/lib  /nix/store/iz2j9crd11ilj97lmz6q3jggrbqwc4bb-libcap-ng-0.7.9/bin
patching script interpreter paths in /nix/store/iz2j9crd11ilj97lmz6q3jggrbqwc4bb-libcap-ng-0.7.9
checking for references to /build in /nix/store/iz2j9crd11ilj97lmz6q3jggrbqwc4bb-libcap-ng-0.7.9...
/nix/store/iz2j9crd11ilj97lmz6q3jggrbqwc4bb-libcap-ng-0.7.9
```
