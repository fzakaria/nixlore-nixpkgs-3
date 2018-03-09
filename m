From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.1.1 -> 1.1.2
Date: Fri, 09 Mar 2018 18:14:55 +0000
Message-ID: <36679.c371898736@nixpkgs.nixlore.dev>
In-Reply-To: <36679@nixpkgs.nixlore.dev>
References: <36679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36679#issuecomment-371898736
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36679&attempt_id=fe76a258-4bae-4479-9ef1-d2308fdb9ef7)

Partial log (click to expand)
```
/nix/store/c28prwhfj0rsqcd5cyc06wv2hqm5hric-qutebrowser-1.1.2/share/qutebrowser/userscripts/password_fill: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/c28prwhfj0rsqcd5cyc06wv2hqm5hric-qutebrowser-1.1.2/share/qutebrowser/userscripts/openfeeds: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python3"
/nix/store/c28prwhfj0rsqcd5cyc06wv2hqm5hric-qutebrowser-1.1.2/share/qutebrowser/userscripts/open_download: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/c28prwhfj0rsqcd5cyc06wv2hqm5hric-qutebrowser-1.1.2/share/qutebrowser/userscripts/format_json: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/c28prwhfj0rsqcd5cyc06wv2hqm5hric-qutebrowser-1.1.2/share/qutebrowser/userscripts/dmenu_qutebrowser: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/c28prwhfj0rsqcd5cyc06wv2hqm5hric-qutebrowser-1.1.2/share/qutebrowser/userscripts/cast: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/c28prwhfj0rsqcd5cyc06wv2hqm5hric-qutebrowser-1.1.2...
wrapping `/nix/store/c28prwhfj0rsqcd5cyc06wv2hqm5hric-qutebrowser-1.1.2/bin/.qutebrowser-wrapped'...
postPatchMkspecs
/nix/store/c28prwhfj0rsqcd5cyc06wv2hqm5hric-qutebrowser-1.1.2
```
