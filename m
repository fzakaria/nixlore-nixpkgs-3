From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.09] net_snmp: fix CVE-2018-18065
Date: Tue, 09 Oct 2018 22:11:23 +0000
Message-ID: <48125.c428370908@nixpkgs.nixlore.dev>
In-Reply-To: <48125@nixpkgs.nixlore.dev>
References: <48125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48125#issuecomment-428370908
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48125&attempt_id=4525d92f-17ef-4186-b7df-04f452c6147d)

Attempted: net_snmp

Partial log (click to expand)
```
gzipping man pages under /nix/store/csb4yrcpwsbvw58kzp3d9qxrlxym7c9z-net-snmp-5.7.3/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/csb4yrcpwsbvw58kzp3d9qxrlxym7c9z-net-snmp-5.7.3/lib  /nix/store/csb4yrcpwsbvw58kzp3d9qxrlxym7c9z-net-snmp-5.7.3/bin  /nix/store/csb4yrcpwsbvw58kzp3d9qxrlxym7c9z-net-snmp-5.7.3/sbin
patching script interpreter paths in /nix/store/csb4yrcpwsbvw58kzp3d9qxrlxym7c9z-net-snmp-5.7.3
/nix/store/csb4yrcpwsbvw58kzp3d9qxrlxym7c9z-net-snmp-5.7.3/bin/net-snmp-config: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/csb4yrcpwsbvw58kzp3d9qxrlxym7c9z-net-snmp-5.7.3/bin/net-snmp-create-v3-user: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/csb4yrcpwsbvw58kzp3d9qxrlxym7c9z-net-snmp-5.7.3/bin/mib2c-update: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/csb4yrcpwsbvw58kzp3d9qxrlxym7c9z-net-snmp-5.7.3...
moving /nix/store/csb4yrcpwsbvw58kzp3d9qxrlxym7c9z-net-snmp-5.7.3/sbin/* to /nix/store/csb4yrcpwsbvw58kzp3d9qxrlxym7c9z-net-snmp-5.7.3/bin
/nix/store/csb4yrcpwsbvw58kzp3d9qxrlxym7c9z-net-snmp-5.7.3
```
