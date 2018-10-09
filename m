From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] net_snmp: fix CVE-2018-18065
Date: Tue, 09 Oct 2018 21:31:56 +0000
Message-ID: <48123.c428360106@nixpkgs.nixlore.dev>
In-Reply-To: <48123@nixpkgs.nixlore.dev>
References: <48123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48123#issuecomment-428360106
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48123&attempt_id=9504a8d4-118b-44dc-a032-c95adf595f95)

Attempted: net_snmp

Partial log (click to expand)
```
gzipping man pages under /nix/store/39pkydwlzsgzb82ji8y4a7whq8l8xgig-net-snmp-5.7.3/share/man/
strip is /nix/store/428gs2z4b8f9byvghzlpbjwjb3a7jwxx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/39pkydwlzsgzb82ji8y4a7whq8l8xgig-net-snmp-5.7.3/lib  /nix/store/39pkydwlzsgzb82ji8y4a7whq8l8xgig-net-snmp-5.7.3/bin  /nix/store/39pkydwlzsgzb82ji8y4a7whq8l8xgig-net-snmp-5.7.3/sbin
patching script interpreter paths in /nix/store/39pkydwlzsgzb82ji8y4a7whq8l8xgig-net-snmp-5.7.3
/nix/store/39pkydwlzsgzb82ji8y4a7whq8l8xgig-net-snmp-5.7.3/bin/net-snmp-create-v3-user: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/39pkydwlzsgzb82ji8y4a7whq8l8xgig-net-snmp-5.7.3/bin/net-snmp-config: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/39pkydwlzsgzb82ji8y4a7whq8l8xgig-net-snmp-5.7.3/bin/mib2c-update: interpreter directive changed from "/bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/39pkydwlzsgzb82ji8y4a7whq8l8xgig-net-snmp-5.7.3...
moving /nix/store/39pkydwlzsgzb82ji8y4a7whq8l8xgig-net-snmp-5.7.3/sbin/* to /nix/store/39pkydwlzsgzb82ji8y4a7whq8l8xgig-net-snmp-5.7.3/bin
/nix/store/39pkydwlzsgzb82ji8y4a7whq8l8xgig-net-snmp-5.7.3
```
