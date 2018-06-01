From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coqPackages.contribs.aac-tactics: enable for Coq 8.7 and 8.8
Date: Fri, 01 Jun 2018 17:30:27 +0000
Message-ID: <41351.c393951926@nixpkgs.nixlore.dev>
In-Reply-To: <41351@nixpkgs.nixlore.dev>
References: <41351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41351#issuecomment-393951926
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41351&attempt_id=b14e6a69-ac4e-4373-aff4-d53f6fc62e55)

Attempted: coqPackages_8_8.contribs.aac-tactics, coqPackages_8_7.contribs.aac-tactics

Partial log (click to expand)
```
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
strip is /nix/store/92d2ifxcni4n3zx9s8wnkcjlvnx5ajlc-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/05yv12vvvqiag8dybmcq2ary94czxdif-coq8.8-aac-tactics-20180530/lib
stripping (with command strip and flags -S) in /nix/store/ii8pph0rzm45nx87zp3vrk1nyyjaa2cd-coq8.7-aac-tactics-20180530/lib
patching script interpreter paths in /nix/store/05yv12vvvqiag8dybmcq2ary94czxdif-coq8.8-aac-tactics-20180530
patching script interpreter paths in /nix/store/ii8pph0rzm45nx87zp3vrk1nyyjaa2cd-coq8.7-aac-tactics-20180530
checking for references to /build in /nix/store/05yv12vvvqiag8dybmcq2ary94czxdif-coq8.8-aac-tactics-20180530...
checking for references to /build in /nix/store/ii8pph0rzm45nx87zp3vrk1nyyjaa2cd-coq8.7-aac-tactics-20180530...
/nix/store/05yv12vvvqiag8dybmcq2ary94czxdif-coq8.8-aac-tactics-20180530
/nix/store/ii8pph0rzm45nx87zp3vrk1nyyjaa2cd-coq8.7-aac-tactics-20180530
```
