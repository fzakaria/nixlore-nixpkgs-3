From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] accounts-sso updates
Date: Fri, 30 Nov 2018 03:06:32 +0000
Message-ID: <51263.c443075347@nixpkgs.nixlore.dev>
In-Reply-To: <51263@nixpkgs.nixlore.dev>
References: <51263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51263#issuecomment-443075347
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51263&attempt_id=d08dbab3-3599-4a24-9b0e-79eccab7b21f)

Attempted: gsignondPlugins.mail

Partial log (click to expand)
```
glibPreFixupPhase
glibPreFixupPhase
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/16jd9c7lj7l66wvrwmzm9byqjqqhw0hk-gsignond-plugin-mail-0.3.0
shrinking /nix/store/16jd9c7lj7l66wvrwmzm9byqjqqhw0hk-gsignond-plugin-mail-0.3.0/lib/gsignond/gplugins/libmail.so
strip is /nix/store/qjrnv0qw44bw1hc23zhfh26xd1c25dfs-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/16jd9c7lj7l66wvrwmzm9byqjqqhw0hk-gsignond-plugin-mail-0.3.0/lib
patching script interpreter paths in /nix/store/16jd9c7lj7l66wvrwmzm9byqjqqhw0hk-gsignond-plugin-mail-0.3.0
checking for references to /build in /nix/store/16jd9c7lj7l66wvrwmzm9byqjqqhw0hk-gsignond-plugin-mail-0.3.0...
/nix/store/16jd9c7lj7l66wvrwmzm9byqjqqhw0hk-gsignond-plugin-mail-0.3.0
```
