From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isync: add zlib dep for compression support
Date: Sat, 29 Sep 2018 04:14:55 +0000
Message-ID: <47508.c425614324@nixpkgs.nixlore.dev>
In-Reply-To: <47508@nixpkgs.nixlore.dev>
References: <47508@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47508#issuecomment-425614324
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47508&attempt_id=d8454358-481f-43c4-8857-b2fa80bcf11a)

Attempted: isync

Partial log (click to expand)
```
shrinking /nix/store/nni30xfmlsp2vm2ah5g7iz5dqkhy6s19-isync-1.3.0/bin/mbsync
shrinking /nix/store/nni30xfmlsp2vm2ah5g7iz5dqkhy6s19-isync-1.3.0/bin/mdconvert
shrinking /nix/store/nni30xfmlsp2vm2ah5g7iz5dqkhy6s19-isync-1.3.0/bin/isync
gzipping man pages under /nix/store/nni30xfmlsp2vm2ah5g7iz5dqkhy6s19-isync-1.3.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/nni30xfmlsp2vm2ah5g7iz5dqkhy6s19-isync-1.3.0/bin
patching script interpreter paths in /nix/store/nni30xfmlsp2vm2ah5g7iz5dqkhy6s19-isync-1.3.0
/nix/store/nni30xfmlsp2vm2ah5g7iz5dqkhy6s19-isync-1.3.0/bin/mbsync-get-cert: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/nni30xfmlsp2vm2ah5g7iz5dqkhy6s19-isync-1.3.0...
/nix/store/nni30xfmlsp2vm2ah5g7iz5dqkhy6s19-isync-1.3.0
```
