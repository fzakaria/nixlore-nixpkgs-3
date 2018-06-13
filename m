From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kubernetes: 1.10.3 -> 1.10.4
Date: Wed, 13 Jun 2018 12:47:03 +0000
Message-ID: <41888.c396924733@nixpkgs.nixlore.dev>
In-Reply-To: <41888@nixpkgs.nixlore.dev>
References: <41888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41888#issuecomment-396924733
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41888&attempt_id=cd751b22-b535-4503-85d0-9f60e84018ed)

Attempted: kubernetes

Partial log (click to expand)
```
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/w3yfdz9mvgm7jcn1771zgyh1i4y90sfx-kubernetes-1.10.4-man
checking for references to /build in /nix/store/w3yfdz9mvgm7jcn1771zgyh1i4y90sfx-kubernetes-1.10.4-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/h9p994rns07vpnb8ghb7qcikxlhi8srb-kubernetes-1.10.4-pause
shrinking /nix/store/h9p994rns07vpnb8ghb7qcikxlhi8srb-kubernetes-1.10.4-pause/bin/pause
strip is /nix/store/21ymadblbmsbb2bk4q7gl4kjasp8zmgd-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/h9p994rns07vpnb8ghb7qcikxlhi8srb-kubernetes-1.10.4-pause/bin
patching script interpreter paths in /nix/store/h9p994rns07vpnb8ghb7qcikxlhi8srb-kubernetes-1.10.4-pause
checking for references to /build in /nix/store/h9p994rns07vpnb8ghb7qcikxlhi8srb-kubernetes-1.10.4-pause...
/nix/store/sbbm62gw0by1ma6nq6s0vz7lshi8s7af-kubernetes-1.10.4
```
