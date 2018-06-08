From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] burp: 2.1.32 -> 2.2.4
Date: Fri, 08 Jun 2018 18:35:52 +0000
Message-ID: <41721.c395850561@nixpkgs.nixlore.dev>
In-Reply-To: <41721@nixpkgs.nixlore.dev>
References: <41721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41721#issuecomment-395850561
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41721&attempt_id=32c25d69-dc23-4df9-b0ee-421d9daa52c8)

Attempted: burp

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/j1civz0ikprwmj53dw3qmgcpiqm1kpxx-burp-2.2.4
/nix/store/j1civz0ikprwmj53dw3qmgcpiqm1kpxx-burp-2.2.4/share/burp/scripts/ssl_extra_checks_script: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/j1civz0ikprwmj53dw3qmgcpiqm1kpxx-burp-2.2.4/share/burp/scripts/notify_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/j1civz0ikprwmj53dw3qmgcpiqm1kpxx-burp-2.2.4/share/burp/scripts/timer_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/j1civz0ikprwmj53dw3qmgcpiqm1kpxx-burp-2.2.4/share/burp/scripts/backup_tool_script: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
/nix/store/j1civz0ikprwmj53dw3qmgcpiqm1kpxx-burp-2.2.4/share/burp/scripts/summary_script: interpreter directive changed from "/bin/sh" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/sh"
/nix/store/j1civz0ikprwmj53dw3qmgcpiqm1kpxx-burp-2.2.4/sbin/burp_ca: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/9rv2bzx7jz6wjbaxij5qq580qvzksj4i-bash-4.4-p19/bin/bash"
checking for references to /build in /nix/store/j1civz0ikprwmj53dw3qmgcpiqm1kpxx-burp-2.2.4...
moving /nix/store/j1civz0ikprwmj53dw3qmgcpiqm1kpxx-burp-2.2.4/sbin/* to /nix/store/j1civz0ikprwmj53dw3qmgcpiqm1kpxx-burp-2.2.4/bin
/nix/store/j1civz0ikprwmj53dw3qmgcpiqm1kpxx-burp-2.2.4
```
