From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getdns: init at 1.3.0
Date: Tue, 13 Feb 2018 10:12:20 +0000
Message-ID: <34921.c365216607@nixpkgs.nixlore.dev>
In-Reply-To: <34921@nixpkgs.nixlore.dev>
References: <34921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34921#issuecomment-365216607
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.34921&attempt_id=6e0ebc3d-f6e9-45f5-aefd-e26af138139b)

Partial log (click to expand)
```
***  validation, we strongly recommend removing the trust anchors
***  on the default location when there is no active external
***  trust anchor management keeping it up-to-date.
***
post-installation fixup
gzipping man pages under /nix/store/0pqmghn455vvq1crnv37r42c1sb44hds-getdns-1.3.0/share/man/
strip is /nix/store/5a88zk3jgimdmzg8rfhvm93kxib3njf9-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/0pqmghn455vvq1crnv37r42c1sb44hds-getdns-1.3.0/lib  /nix/store/0pqmghn455vvq1crnv37r42c1sb44hds-getdns-1.3.0/bin
patching script interpreter paths in /nix/store/0pqmghn455vvq1crnv37r42c1sb44hds-getdns-1.3.0
/nix/store/0pqmghn455vvq1crnv37r42c1sb44hds-getdns-1.3.0
```
