From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kcgi: 0.10.5 -> 0.10.6
Date: Tue, 19 Jun 2018 17:42:00 +0000
Message-ID: <42251.c398484644@nixpkgs.nixlore.dev>
In-Reply-To: <42251@nixpkgs.nixlore.dev>
References: <42251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42251#issuecomment-398484644
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42251&attempt_id=d2f30ce2-56d3-4ac1-a8ba-8a85e19d3c75)

Attempted: kcgi

Partial log (click to expand)
```
install -m 0555 kfcgi /nix/store/ccbaxip2mgn7wk1lbqbxnh4x6cmrj3xv-kcgi-0.10.6//sbin
install -m 0444 template.xml sample.c samplepp.cc sample-fcgi.c sample-cgi.c /nix/store/ccbaxip2mgn7wk1lbqbxnh4x6cmrj3xv-kcgi-0.10.6//share/kcgi
post-installation fixup
moving /nix/store/ccbaxip2mgn7wk1lbqbxnh4x6cmrj3xv-kcgi-0.10.6/man to /nix/store/ccbaxip2mgn7wk1lbqbxnh4x6cmrj3xv-kcgi-0.10.6/share/man
gzipping man pages under /nix/store/ccbaxip2mgn7wk1lbqbxnh4x6cmrj3xv-kcgi-0.10.6/share/man/
strip is /nix/store/8q05v40n0f7amgw70pk6bkb23r7hrzgn-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/ccbaxip2mgn7wk1lbqbxnh4x6cmrj3xv-kcgi-0.10.6/lib  /nix/store/ccbaxip2mgn7wk1lbqbxnh4x6cmrj3xv-kcgi-0.10.6/sbin
patching script interpreter paths in /nix/store/ccbaxip2mgn7wk1lbqbxnh4x6cmrj3xv-kcgi-0.10.6
moving /nix/store/ccbaxip2mgn7wk1lbqbxnh4x6cmrj3xv-kcgi-0.10.6/sbin/* to /nix/store/ccbaxip2mgn7wk1lbqbxnh4x6cmrj3xv-kcgi-0.10.6/bin
/nix/store/ccbaxip2mgn7wk1lbqbxnh4x6cmrj3xv-kcgi-0.10.6
```
