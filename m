From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] v8_6_x: 6.2.414.27 -> 6.6.335
Date: Mon, 19 Mar 2018 00:27:11 +0000
Message-ID: <37344.c374070600@nixpkgs.nixlore.dev>
In-Reply-To: <37344@nixpkgs.nixlore.dev>
References: <37344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37344#issuecomment-374070600
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37344&attempt_id=5d897688-c404-4a03-ad00-bce9b20c0277)

Attempted: v8_6_x

Partial log (click to expand)
```
shrinking /nix/store/la04m55w302h4jzmhh44yzd2kgjcxm1m-v8-6.6.335/lib/libicuuc.so
shrinking /nix/store/la04m55w302h4jzmhh44yzd2kgjcxm1m-v8-6.6.335/lib/libv8_libbase.so
shrinking /nix/store/la04m55w302h4jzmhh44yzd2kgjcxm1m-v8-6.6.335/lib/libicui18n.so
shrinking /nix/store/la04m55w302h4jzmhh44yzd2kgjcxm1m-v8-6.6.335/lib/libv8_libplatform.so
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/la04m55w302h4jzmhh44yzd2kgjcxm1m-v8-6.6.335/lib  /nix/store/la04m55w302h4jzmhh44yzd2kgjcxm1m-v8-6.6.335/bin
patching script interpreter paths in /nix/store/la04m55w302h4jzmhh44yzd2kgjcxm1m-v8-6.6.335
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
checking for references to /tmp/nix-build-v8-6.6.335.drv-0 in /nix/store/la04m55w302h4jzmhh44yzd2kgjcxm1m-v8-6.6.335...
/nix/store/la04m55w302h4jzmhh44yzd2kgjcxm1m-v8-6.6.335
```
