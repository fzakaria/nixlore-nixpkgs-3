From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curaByDagoma: init at 1520506579
Date: Sun, 01 Apr 2018 11:33:21 +0000
Message-ID: <38075.c377780568@nixpkgs.nixlore.dev>
In-Reply-To: <38075@nixpkgs.nixlore.dev>
References: <38075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38075#issuecomment-377780568
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38075&attempt_id=c85da339-18d4-4cee-8d27-0fb691654dba)

Attempted: curaByDagoma

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/g17fw8n0s642sdgdman89x629d8xd323-curabydagoma-1520506579
shrinking /nix/store/g17fw8n0s642sdgdman89x629d8xd323-curabydagoma-1520506579/curabydago/CuraEngine
cannot find section .dynamic
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/g17fw8n0s642sdgdman89x629d8xd323-curabydagoma-1520506579/bin
patching script interpreter paths in /nix/store/g17fw8n0s642sdgdman89x629d8xd323-curabydagoma-1520506579
/nix/store/g17fw8n0s642sdgdman89x629d8xd323-curabydagoma-1520506579/bin/curabydago: interpreter directive changed from "/bin/sh" to "/nix/store/q1g0rl8zfmz7r371fp5p42p4acmv297d-bash-4.4-p19/bin/sh"
checking for references to /tmp/nix-build-curabydagoma-1520506579.drv-0 in /nix/store/g17fw8n0s642sdgdman89x629d8xd323-curabydagoma-1520506579...
cannot find section .dynamic
```
