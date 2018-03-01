From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ccache: 3.3.5 -> 3.4.1
Date: Thu, 01 Mar 2018 14:30:51 +0000
Message-ID: <36110.c369609288@nixpkgs.nixlore.dev>
In-Reply-To: <36110@nixpkgs.nixlore.dev>
References: <36110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36110#issuecomment-369609288
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36110&attempt_id=c33dbefd-2c2f-4fc9-8f85-b15969d8814e)

Partial log (click to expand)
```
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/bk3hvkxywzc537m2w3di68aw7pwz80df-ccache-3.4.1/bin 
patching script interpreter paths in /nix/store/bk3hvkxywzc537m2w3di68aw7pwz80df-ccache-3.4.1
checking for references to /tmp/nix-build-ccache-3.4.1.drv-0 in /nix/store/bk3hvkxywzc537m2w3di68aw7pwz80df-ccache-3.4.1...
shrinking RPATHs of ELF executables and libraries in /nix/store/4s2spa0783wj0p51hacmkclli4hhi9vg-ccache-3.4.1-man
gzipping man pages under /nix/store/4s2spa0783wj0p51hacmkclli4hhi9vg-ccache-3.4.1-man/share/man/
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
patching script interpreter paths in /nix/store/4s2spa0783wj0p51hacmkclli4hhi9vg-ccache-3.4.1-man
checking for references to /tmp/nix-build-ccache-3.4.1.drv-0 in /nix/store/4s2spa0783wj0p51hacmkclli4hhi9vg-ccache-3.4.1-man...
/nix/store/bk3hvkxywzc537m2w3di68aw7pwz80df-ccache-3.4.1
```
