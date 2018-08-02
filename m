From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] polkit: 0.113 -> 0.115
Date: Thu, 02 Aug 2018 18:41:52 +0000
Message-ID: <43127.c410027836@nixpkgs.nixlore.dev>
In-Reply-To: <43127@nixpkgs.nixlore.dev>
References: <43127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43127#issuecomment-410027836
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43127&attempt_id=88581e51-3528-4569-ae0b-780a48073fa3)

Attempted: polkit

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/x5xi2hw96klldyv7szyljmi9xpd82973-polkit-0.114
shrinking /nix/store/x5xi2hw96klldyv7szyljmi9xpd82973-polkit-0.114/lib/libpolkit-agent-1.so.0.0.0
shrinking /nix/store/x5xi2hw96klldyv7szyljmi9xpd82973-polkit-0.114/lib/polkit-1/polkit-agent-helper-1
shrinking /nix/store/x5xi2hw96klldyv7szyljmi9xpd82973-polkit-0.114/lib/polkit-1/polkitd
shrinking /nix/store/x5xi2hw96klldyv7szyljmi9xpd82973-polkit-0.114/lib/libpolkit-gobject-1.so.0.0.0
strip is /nix/store/ah0va6j4cnwj9nx4j6rwcfc8nh785jwm-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x5xi2hw96klldyv7szyljmi9xpd82973-polkit-0.114/lib
patching script interpreter paths in /nix/store/x5xi2hw96klldyv7szyljmi9xpd82973-polkit-0.114
checking for references to /build in /nix/store/x5xi2hw96klldyv7szyljmi9xpd82973-polkit-0.114...
/nix/store/hqfvkv2iak87wg1h7za359vx5ai0dg08-polkit-0.114-bin
```
