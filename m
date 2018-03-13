From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.1.1 -> 1.2.0
Date: Tue, 13 Mar 2018 17:35:28 +0000
Message-ID: <36916.c372752610@nixpkgs.nixlore.dev>
In-Reply-To: <36916@nixpkgs.nixlore.dev>
References: <36916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36916#issuecomment-372752610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36916&attempt_id=6aed77f0-9c2b-49a6-8178-ac36ea050447)

Attempted: qutebrowser

Partial log (click to expand)
```
/nix/store/v72z0rqi319hh2m3gn3isvwnq5kkqvk2-qutebrowser-1.2.0/share/qutebrowser/userscripts/password_fill: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/v72z0rqi319hh2m3gn3isvwnq5kkqvk2-qutebrowser-1.2.0/share/qutebrowser/userscripts/openfeeds: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/9yr86q335k2k5ccznfcxsw0dq11zrwsw-python3-3.6.4/bin/python3"
/nix/store/v72z0rqi319hh2m3gn3isvwnq5kkqvk2-qutebrowser-1.2.0/share/qutebrowser/userscripts/open_download: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/v72z0rqi319hh2m3gn3isvwnq5kkqvk2-qutebrowser-1.2.0/share/qutebrowser/userscripts/format_json: interpreter directive changed from "/bin/sh" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/sh"
/nix/store/v72z0rqi319hh2m3gn3isvwnq5kkqvk2-qutebrowser-1.2.0/share/qutebrowser/userscripts/dmenu_qutebrowser: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
/nix/store/v72z0rqi319hh2m3gn3isvwnq5kkqvk2-qutebrowser-1.2.0/share/qutebrowser/userscripts/cast: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/lnws52qanbi5vz8qg24v4ym57nznfndg-bash-4.4-p12/bin/bash"
checking for references to /build in /nix/store/v72z0rqi319hh2m3gn3isvwnq5kkqvk2-qutebrowser-1.2.0...
wrapping `/nix/store/v72z0rqi319hh2m3gn3isvwnq5kkqvk2-qutebrowser-1.2.0/bin/.qutebrowser-wrapped'...
postPatchMkspecs
/nix/store/v72z0rqi319hh2m3gn3isvwnq5kkqvk2-qutebrowser-1.2.0
```
