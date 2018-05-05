From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Zabbix-agent 3.4
Date: Sat, 05 May 2018 05:32:42 +0000
Message-ID: <39925.c386781021@nixpkgs.nixlore.dev>
In-Reply-To: <39925@nixpkgs.nixlore.dev>
References: <39925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39925#issuecomment-386781021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39925&attempt_id=e49c8dad-74e5-4a1a-b99a-769c0fa1b81b)

Attempted: zabbix34

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/lwszk59i20wcrmqfjn71mwyv8g67nsr6-zabbix-agent-3.4.8
shrinking /nix/store/lwszk59i20wcrmqfjn71mwyv8g67nsr6-zabbix-agent-3.4.8/bin/zabbix_sender
shrinking /nix/store/lwszk59i20wcrmqfjn71mwyv8g67nsr6-zabbix-agent-3.4.8/bin/zabbix_get
shrinking /nix/store/lwszk59i20wcrmqfjn71mwyv8g67nsr6-zabbix-agent-3.4.8/sbin/zabbix_agentd
gzipping man pages under /nix/store/lwszk59i20wcrmqfjn71mwyv8g67nsr6-zabbix-agent-3.4.8/share/man/
strip is /nix/store/gp7fylxwn18b7pl2c18ks89hsiaxyfvf-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/lwszk59i20wcrmqfjn71mwyv8g67nsr6-zabbix-agent-3.4.8/lib  /nix/store/lwszk59i20wcrmqfjn71mwyv8g67nsr6-zabbix-agent-3.4.8/bin  /nix/store/lwszk59i20wcrmqfjn71mwyv8g67nsr6-zabbix-agent-3.4.8/sbin
patching script interpreter paths in /nix/store/lwszk59i20wcrmqfjn71mwyv8g67nsr6-zabbix-agent-3.4.8
checking for references to /build in /nix/store/lwszk59i20wcrmqfjn71mwyv8g67nsr6-zabbix-agent-3.4.8...
moving /nix/store/lwszk59i20wcrmqfjn71mwyv8g67nsr6-zabbix-agent-3.4.8/sbin/* to /nix/store/lwszk59i20wcrmqfjn71mwyv8g67nsr6-zabbix-agent-3.4.8/bin
```
