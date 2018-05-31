From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom, atom-beta: 1.27.1 -> 1.27.2, 1.28.0-beta1 -> 1.28.0-beta2
Date: Thu, 31 May 2018 16:09:31 +0000
Message-ID: <41318.c393584904@nixpkgs.nixlore.dev>
In-Reply-To: <41318@nixpkgs.nixlore.dev>
References: <41318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41318#issuecomment-393584904
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41318&attempt_id=1c277221-8a23-406b-be35-b10cb14d80f0)

Attempted: atom, atom-beta

Partial log (click to expand)
```
/nix/store/83x2dp62z1a9wqg3q11rs6bav5vj88ny-atom-1.27.2/share/atom/resources/app/apm/node_modules/open/vendor/xdg-open: interpreter directive changed from "/bin/sh" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/sh"
/nix/store/83x2dp62z1a9wqg3q11rs6bav5vj88ny-atom-1.27.2/share/atom/resources/app/apm/node_modules/keytar/script/cibuild: interpreter directive changed from "/bin/bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/83x2dp62z1a9wqg3q11rs6bav5vj88ny-atom-1.27.2/share/atom/resources/app/apm/script/postinstall.sh: interpreter directive changed from "/bin/bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
/nix/store/83x2dp62z1a9wqg3q11rs6bav5vj88ny-atom-1.27.2/share/atom/resources/app/atom.sh: interpreter directive changed from "/bin/bash" to "/nix/store/m47apl3hq3i52fzy2cz24378p0xn4lyx-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/83x2dp62z1a9wqg3q11rs6bav5vj88ny-atom-1.27.2...
cannot find section .dynamic
file /nix/store/83x2dp62z1a9wqg3q11rs6bav5vj88ny-atom-1.27.2/share/atom/atom had a PT_GNU_STACK program header, converted
file /nix/store/83x2dp62z1a9wqg3q11rs6bav5vj88ny-atom-1.27.2/share/atom/resources/app/apm/bin/node had a PT_GNU_STACK program header, converted
/nix/store/83x2dp62z1a9wqg3q11rs6bav5vj88ny-atom-1.27.2
/nix/store/jrm3xl61hdlnapshcf1gzllgfpjlvr8p-atom-beta-1.28.0-beta2
```
