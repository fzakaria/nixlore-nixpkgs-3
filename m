From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmidecode: 3.1 -> 3.2
Date: Fri, 21 Sep 2018 00:41:27 +0000
Message-ID: <47087.c423377831@nixpkgs.nixlore.dev>
In-Reply-To: <47087@nixpkgs.nixlore.dev>
References: <47087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47087#issuecomment-423377831
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47087&attempt_id=16262410-acc7-4373-8b10-7e3183b73d39)

Attempted: dmidecode

Partial log (click to expand)
```
shrinking /nix/store/kq4hdd24yhm0rm1cj8mm471m312izy5j-dmidecode-3.2/sbin/ownership
shrinking /nix/store/kq4hdd24yhm0rm1cj8mm471m312izy5j-dmidecode-3.2/sbin/biosdecode
shrinking /nix/store/kq4hdd24yhm0rm1cj8mm471m312izy5j-dmidecode-3.2/sbin/vpddecode
gzipping man pages under /nix/store/kq4hdd24yhm0rm1cj8mm471m312izy5j-dmidecode-3.2/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/kq4hdd24yhm0rm1cj8mm471m312izy5j-dmidecode-3.2/sbin
patching script interpreter paths in /nix/store/kq4hdd24yhm0rm1cj8mm471m312izy5j-dmidecode-3.2
checking for references to /build in /nix/store/kq4hdd24yhm0rm1cj8mm471m312izy5j-dmidecode-3.2...
moving /nix/store/kq4hdd24yhm0rm1cj8mm471m312izy5j-dmidecode-3.2/sbin/* to /nix/store/kq4hdd24yhm0rm1cj8mm471m312izy5j-dmidecode-3.2/bin
/nix/store/kq4hdd24yhm0rm1cj8mm471m312izy5j-dmidecode-3.2
```
