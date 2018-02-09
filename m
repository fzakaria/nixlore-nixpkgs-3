From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libproxy: fix building on darwin
Date: Fri, 09 Feb 2018 16:00:27 +0000
Message-ID: <34765.c364475255@nixpkgs.nixlore.dev>
In-Reply-To: <34765@nixpkgs.nixlore.dev>
References: <34765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34765#issuecomment-364475255
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.gsc.io/?key=nixos/nixpkgs.34765&attempt_id=62d568d4-1b9a-4030-8816-34d16151cdc0)

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/00bq3bkbchqdfs669nlad4zqrzmvs4wb-libproxy-0.4.15/lib  /nix/store/00bq3bkbchqdfs669nlad4zqrzmvs4wb-libproxy-0.4.15/bin
patching script interpreter paths in /nix/store/00bq3bkbchqdfs669nlad4zqrzmvs4wb-libproxy-0.4.15
/nix/store/00bq3bkbchqdfs669nlad4zqrzmvs4wb-libproxy-0.4.15/lib/libproxy.1.0.0.dylib: fixing dylib
/nix/store/00bq3bkbchqdfs669nlad4zqrzmvs4wb-libproxy-0.4.15/lib/libproxy.1.0.0.dylib: fixing dylib
/nix/store/00bq3bkbchqdfs669nlad4zqrzmvs4wb-libproxy-0.4.15/lib/libproxy.1.0.0.dylib: fixing dylib
/nix/store/00bq3bkbchqdfs669nlad4zqrzmvs4wb-libproxy-0.4.15/lib/libproxy.1.0.0.dylib: fixing dylib
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/kflaj7kz39dy5gv8xv1c595bj98lxffi-libproxy-0.4.15-dev/lib
patching script interpreter paths in /nix/store/kflaj7kz39dy5gv8xv1c595bj98lxffi-libproxy-0.4.15-dev
/nix/store/00bq3bkbchqdfs669nlad4zqrzmvs4wb-libproxy-0.4.15
```
