From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssl{,1_1_0} update (1.0.2o, 1.1.0h)
Date: Tue, 27 Mar 2018 19:55:29 +0000
Message-ID: <37931.c376653840@nixpkgs.nixlore.dev>
In-Reply-To: <37931@nixpkgs.nixlore.dev>
References: <37931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37931#issuecomment-376653840
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37931&attempt_id=cdb6474b-b166-47a2-b58a-37b60aa826c7)

Attempted: openssl, openssl_1_1_0

Partial log (click to expand)
```
checking for references to /build in /nix/store/jpv90dqgvwiz9qpff2avp2v8h9p1a952-openssl-1.1.0h...
shrinking RPATHs of ELF executables and libraries in /nix/store/l6cccvdf3aw0fwbqkjgm30irc2c59fvd-openssl-1.1.0h-man
gzipping man pages under /nix/store/l6cccvdf3aw0fwbqkjgm30irc2c59fvd-openssl-1.1.0h-man/share/man/
patching script interpreter paths in /nix/store/l6cccvdf3aw0fwbqkjgm30irc2c59fvd-openssl-1.1.0h-man
checking for references to /build in /nix/store/l6cccvdf3aw0fwbqkjgm30irc2c59fvd-openssl-1.1.0h-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/k3b2j7pjihsnrfg5bzi9r3n5bfcdjvxj-openssl-1.1.0h-debug
patching script interpreter paths in /nix/store/k3b2j7pjihsnrfg5bzi9r3n5bfcdjvxj-openssl-1.1.0h-debug
checking for references to /build in /nix/store/k3b2j7pjihsnrfg5bzi9r3n5bfcdjvxj-openssl-1.1.0h-debug...
/nix/store/nizmvf71vzyd6l5iz4nqi838z0sqhz4y-openssl-1.0.2o-bin
/nix/store/axgxbh1cgyngyv72k1d7h08m1gx14swk-openssl-1.1.0h-bin
```
