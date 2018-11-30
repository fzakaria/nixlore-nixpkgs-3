From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] accounts-sso updates
Date: Fri, 30 Nov 2018 19:28:15 +0000
Message-ID: <51263.c443312852@nixpkgs.nixlore.dev>
In-Reply-To: <51263@nixpkgs.nixlore.dev>
References: <51263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51263#issuecomment-443312852
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51263&attempt_id=ffb22ae3-2a5c-4f0e-9fc4-99f5bc4180cf)

Attempted: gsignondPlugins.mail

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ysxvvbkmbv7qa5s5m0k8g9qb2z445s1m-gsignond-plugin-mail-0.3.0
shrinking /nix/store/ysxvvbkmbv7qa5s5m0k8g9qb2z445s1m-gsignond-plugin-mail-0.3.0/lib/gsignond/gplugins/libmail.so
strip is /nix/store/6s8dkfj3irwv52cap2hd9k7gaddklfs1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/ysxvvbkmbv7qa5s5m0k8g9qb2z445s1m-gsignond-plugin-mail-0.3.0/lib
patching script interpreter paths in /nix/store/ysxvvbkmbv7qa5s5m0k8g9qb2z445s1m-gsignond-plugin-mail-0.3.0
checking for references to /build/ in /nix/store/ysxvvbkmbv7qa5s5m0k8g9qb2z445s1m-gsignond-plugin-mail-0.3.0...
/nix/store/ysxvvbkmbv7qa5s5m0k8g9qb2z445s1m-gsignond-plugin-mail-0.3.0
```
