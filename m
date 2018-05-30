From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] strongswan: 5.6.2 -> 5.6.3
Date: Wed, 30 May 2018 00:47:03 +0000
Message-ID: <41237.c392994663@nixpkgs.nixlore.dev>
In-Reply-To: <41237@nixpkgs.nixlore.dev>
References: <41237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41237#issuecomment-392994663
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41237&attempt_id=fd0beeb1-a0d1-445a-b1ce-830156369c5d)

Attempted: strongswan

Partial log (click to expand)
```
post-installation fixup
gzipping man pages under /nix/store/wqxdbxyx59jhhlh2gr70sy3657isifh7-strongswan-5.6.3/share/man/
strip is /nix/store/8yfik687kfccisxnad42j19lfb7ij9b4-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/wqxdbxyx59jhhlh2gr70sy3657isifh7-strongswan-5.6.3/lib  /nix/store/wqxdbxyx59jhhlh2gr70sy3657isifh7-strongswan-5.6.3/libexec  /nix/store/wqxdbxyx59jhhlh2gr70sy3657isifh7-strongswan-5.6.3/bin  /nix/store/wqxdbxyx59jhhlh2gr70sy3657isifh7-strongswan-5.6.3/sbin
patching script interpreter paths in /nix/store/wqxdbxyx59jhhlh2gr70sy3657isifh7-strongswan-5.6.3
/nix/store/wqxdbxyx59jhhlh2gr70sy3657isifh7-strongswan-5.6.3/sbin/ipsec: interpreter directive changed from " /bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
/nix/store/wqxdbxyx59jhhlh2gr70sy3657isifh7-strongswan-5.6.3/libexec/ipsec/_updown: interpreter directive changed from "/bin/sh" to "/nix/store/vnb8q2h7951gd551nm2vq2g6n8296g5b-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/wqxdbxyx59jhhlh2gr70sy3657isifh7-strongswan-5.6.3...
moving /nix/store/wqxdbxyx59jhhlh2gr70sy3657isifh7-strongswan-5.6.3/sbin/* to /nix/store/wqxdbxyx59jhhlh2gr70sy3657isifh7-strongswan-5.6.3/bin
/nix/store/wqxdbxyx59jhhlh2gr70sy3657isifh7-strongswan-5.6.3
```
