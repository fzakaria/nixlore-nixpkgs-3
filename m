From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/mysql: fix service so it works with mysql80 package
Date: Mon, 23 Mar 2020 18:04:03 +0000
Message-ID: <83042.c602765296@nixpkgs.nixlore.dev>
In-Reply-To: <83042@nixpkgs.nixlore.dev>
References: <83042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83042#issuecomment-602765296
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse error rebuild system
```
building Nix...
building the system configuration...
error: while evaluating the attribute 'config.system.build.toplevel' at /home/user/works/src-nix/nixpkgs/nixos/modules/system/activation/top-level.nix:275:5:
while evaluating 'foldr' at /home/user/works/src-nix/nixpkgs/lib/lists.nix:52:20, called from /home/user/works/src-nix/nixpkgs/nixos/modules/system/activation/top-level.nix:139:12:
while evaluating 'fold'' at /home/user/works/src-nix/nixpkgs/lib/lists.nix:55:15, called from /home/user/works/src-nix/nixpkgs/lib/lists.nix:59:8:
while evaluating 'showWarnings' at /home/user/works/src-nix/nixpkgs/lib/trivial.nix:302:28, called from /home/user/works/src-nix/nixpkgs/nixos/modules/system/activation/top-level.nix:136:10:
while evaluating 'foldr' at /home/user/works/src-nix/nixpkgs/lib/lists.nix:52:20, called from /home/user/works/src-nix/nixpkgs/lib/trivial.nix:302:33:
while evaluating 'fold'' at /home/user/works/src-nix/nixpkgs/lib/lists.nix:55:15, called from /home/user/works/src-nix/nixpkgs/lib/lists.nix:59:8:
while evaluating the attribute 'warnings' at undefined position:
while evaluating anonymous function at /home/user/works/src-nix/nixpkgs/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:383:9:
while evaluating the option `warnings':
while evaluating the attribute 'mergedValue' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:415:5:
while evaluating the attribute 'values' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:409:9:
while evaluating the attribute 'values' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:508:7:
while evaluating anonymous function at /home/user/works/src-nix/nixpkgs/lib/modules.nix:395:28, called from /home/user/works/src-nix/nixpkgs/lib/modules.nix:395:17:
while evaluating definitions from `/home/user/works/src-nix/nixpkgs/nixos/modules/system/boot/systemd.nix':
while evaluating 'dischargeProperties' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:467:25, called from /home/user/works/src-nix/nixpkgs/lib/modules.nix:396:137:
while evaluating the attribute 'value' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:281:44:
while evaluating anonymous function at /home/user/works/src-nix/nixpkgs/lib/attrsets.nix:234:10, called from undefined position:
while evaluating anonymous function at /home/user/works/src-nix/nixpkgs/nixos/modules/system/boot/systemd.nix:808:51, called from /home/user/works/src-nix/nixpkgs/lib/attrsets.nix:234:16:
while evaluating 'optional' at /home/user/works/src-nix/nixpkgs/lib/lists.nix:254:20, called from /home/user/works/src-nix/nixpkgs/nixos/modules/system/boot/systemd.nix:809:7:
while evaluating the attribute 'serviceConfig.Type' at undefined position:
while evaluating anonymous function at /home/user/works/src-nix/nixpkgs/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:383:9:
while evaluating the option `systemd.services.mysql.serviceConfig':
while evaluating the attribute 'mergedValue' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:415:5:
while evaluating the attribute 'values' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:409:9:
while evaluating the attribute 'values' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:508:7:
while evaluating anonymous function at /home/user/works/src-nix/nixpkgs/lib/modules.nix:395:28, called from /home/user/works/src-nix/nixpkgs/lib/modules.nix:395:17:
while evaluating definitions from `/home/user/works/src-nix/nixpkgs/nixos/modules/system/boot/systemd.nix':
while evaluating 'dischargeProperties' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:467:25, called from /home/user/works/src-nix/nixpkgs/lib/modules.nix:396:137:
while evaluating the attribute 'condition' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:552:14:
while evaluating the attribute 'condition' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:552:14:
while evaluating the attribute 'preStart' at undefined position:
while evaluating anonymous function at /home/user/works/src-nix/nixpkgs/lib/modules.nix:84:45, called from undefined position:
while evaluating the attribute 'value' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:383:9:
while evaluating the option `systemd.services.mysql.preStart':
while evaluating the attribute 'mergedValue' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:415:5:
while evaluating the attribute 'values' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:409:9:
while evaluating the attribute 'values' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:508:7:
while evaluating anonymous function at /home/user/works/src-nix/nixpkgs/lib/modules.nix:395:28, called from /home/user/works/src-nix/nixpkgs/lib/modules.nix:395:17:
while evaluating definitions from `/home/user/works/src-nix/nixpkgs/nixos/modules/services/databases/mysql.nix':
while evaluating 'dischargeProperties' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:467:25, called from /home/user/works/src-nix/nixpkgs/lib/modules.nix:396:137:
while evaluating the attribute 'value' at /home/user/works/src-nix/nixpkgs/lib/modules.nix:281:44:
while evaluating 'getName' at /home/user/works/src-nix/nixpkgs/lib/strings.nix:485:13, called from /home/user/works/src-nix/nixpkgs/nixos/modules/services/databases/mysql.nix:11:36:
while evaluating 'parse' at /home/user/works/src-nix/nixpkgs/lib/strings.nix:487:14, called from /home/user/works/src-nix/nixpkgs/lib/strings.nix:490:24:
attribute 'name' missing, at /home/user/works/src-nix/nixpkgs/lib/strings.nix:490:30
```
