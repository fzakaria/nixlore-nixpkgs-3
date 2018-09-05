From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: patch scripts
Date: Wed, 05 Sep 2018 17:01:16 +0000
Message-ID: <37316.c418805345@nixpkgs.nixlore.dev>
In-Reply-To: <37316@nixpkgs.nixlore.dev>
References: <37316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37316#issuecomment-418805345
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37316&attempt_id=bfea7a88-4549-48e4-a5ed-ceb4031f1307)

Attempted: qutebrowser

Partial log (click to expand)
```
/nix/store/bs42zlxwqwrda7rgyg3v5rlgxd40sfh7-qutebrowser-1.4.2/share/qutebrowser/userscripts/dmenu_qutebrowser: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/bs42zlxwqwrda7rgyg3v5rlgxd40sfh7-qutebrowser-1.4.2/share/qutebrowser/userscripts/cast: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/bs42zlxwqwrda7rgyg3v5rlgxd40sfh7-qutebrowser-1.4.2/share/qutebrowser/scripts/keytester.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3"
/nix/store/bs42zlxwqwrda7rgyg3v5rlgxd40sfh7-qutebrowser-1.4.2/share/qutebrowser/scripts/dictcli.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3"
/nix/store/bs42zlxwqwrda7rgyg3v5rlgxd40sfh7-qutebrowser-1.4.2/share/qutebrowser/scripts/importer.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/sb88r9crdhinhkm6vpxwzf5zmij86p8v-python3-3.6.6/bin/python3"
/nix/store/bs42zlxwqwrda7rgyg3v5rlgxd40sfh7-qutebrowser-1.4.2/share/qutebrowser/scripts/open_url_in_instance.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/bs42zlxwqwrda7rgyg3v5rlgxd40sfh7-qutebrowser-1.4.2...
wrapping `/nix/store/bs42zlxwqwrda7rgyg3v5rlgxd40sfh7-qutebrowser-1.4.2/bin/.qutebrowser-wrapped'...
postPatchMkspecs
/nix/store/bs42zlxwqwrda7rgyg3v5rlgxd40sfh7-qutebrowser-1.4.2
```
