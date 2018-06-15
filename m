From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cryptsetup: 1.7.5 -> 2.0.2
Date: Fri, 15 Jun 2018 23:43:39 +0000
Message-ID: <38382.c397768137@nixpkgs.nixlore.dev>
In-Reply-To: <38382@nixpkgs.nixlore.dev>
References: <38382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38382#issuecomment-397768137
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38382&attempt_id=be8ca3b8-4d92-4a55-b520-fb5502508b5e)

Attempted: cryptsetup

Partial log (click to expand)
```
shrinking /nix/store/5bigsk1jcm3a94wcpg19crkpy0ksbmqz-cryptsetup-2.0.2/sbin/veritysetup
shrinking /nix/store/5bigsk1jcm3a94wcpg19crkpy0ksbmqz-cryptsetup-2.0.2/sbin/cryptsetup
shrinking /nix/store/5bigsk1jcm3a94wcpg19crkpy0ksbmqz-cryptsetup-2.0.2/lib/libcryptsetup.so.12.2.0
gzipping man pages under /nix/store/5bigsk1jcm3a94wcpg19crkpy0ksbmqz-cryptsetup-2.0.2/share/man/
strip is /nix/store/min150lkigznaayzpwvf8d4jdl1dqvx6-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/5bigsk1jcm3a94wcpg19crkpy0ksbmqz-cryptsetup-2.0.2/lib  /nix/store/5bigsk1jcm3a94wcpg19crkpy0ksbmqz-cryptsetup-2.0.2/sbin
patching script interpreter paths in /nix/store/5bigsk1jcm3a94wcpg19crkpy0ksbmqz-cryptsetup-2.0.2
checking for references to /build in /nix/store/5bigsk1jcm3a94wcpg19crkpy0ksbmqz-cryptsetup-2.0.2...
moving /nix/store/5bigsk1jcm3a94wcpg19crkpy0ksbmqz-cryptsetup-2.0.2/sbin/* to /nix/store/5bigsk1jcm3a94wcpg19crkpy0ksbmqz-cryptsetup-2.0.2/bin
/nix/store/5bigsk1jcm3a94wcpg19crkpy0ksbmqz-cryptsetup-2.0.2
```
