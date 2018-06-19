From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vym: 2.2.4 -> 2.6.11
Date: Tue, 19 Jun 2018 08:05:47 +0000
Message-ID: <42186.c398311919@nixpkgs.nixlore.dev>
In-Reply-To: <42186@nixpkgs.nixlore.dev>
References: <42186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42186#issuecomment-398311919
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42186&attempt_id=0a1fe7c7-2fb5-4e51-ba57-50f2254add01)

Attempted: vym

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/hpwc5cnnmd1pk0lyqnb6n9xi6c9qskla-vym-2.6.11
/nix/store/gpy3r9ss5ngfkib8ylx7jzgahq7m0x5b-patch-shebangs.sh: line 22: warning: command substitution: ignored null byte in input
/nix/store/hpwc5cnnmd1pk0lyqnb6n9xi6c9qskla-vym-2.6.11/vym/scripts/makedist-vym: interpreter directive changed from "/bin/bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
/nix/store/hpwc5cnnmd1pk0lyqnb6n9xi6c9qskla-vym-2.6.11/vym/scripts/screencast: interpreter directive changed from "/bin/bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
/nix/store/hpwc5cnnmd1pk0lyqnb6n9xi6c9qskla-vym-2.6.11/vym/scripts/vivym: interpreter directive changed from "/bin/bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
/nix/store/hpwc5cnnmd1pk0lyqnb6n9xi6c9qskla-vym-2.6.11/vym/scripts/getbinaries: interpreter directive changed from "/bin/bash" to "/nix/store/0aa1ngxygf1iqanfbpdb10klc7r343c0-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/hpwc5cnnmd1pk0lyqnb6n9xi6c9qskla-vym-2.6.11...
postPatchMkspecs
postPatchMkspecs
/nix/store/hpwc5cnnmd1pk0lyqnb6n9xi6c9qskla-vym-2.6.11
```
