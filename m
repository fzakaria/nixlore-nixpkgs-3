From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: 1.4.1 -> 1.4.2
Date: Wed, 05 Sep 2018 14:31:57 +0000
Message-ID: <46096.c418752956@nixpkgs.nixlore.dev>
In-Reply-To: <46096@nixpkgs.nixlore.dev>
References: <46096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46096#issuecomment-418752956
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46096&attempt_id=981009ae-8d81-4a66-afa8-2618a352c01b)

Attempted: qutebrowser

Partial log (click to expand)
```
/nix/store/5v2mm13wfwzh719qxc3sskahvfwnq362-qutebrowser-1.4.2/share/qutebrowser/userscripts/view_in_mpv: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/5v2mm13wfwzh719qxc3sskahvfwnq362-qutebrowser-1.4.2/share/qutebrowser/userscripts/taskadd: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/5v2mm13wfwzh719qxc3sskahvfwnq362-qutebrowser-1.4.2/share/qutebrowser/userscripts/tor_identity: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/5v2mm13wfwzh719qxc3sskahvfwnq362-qutebrowser-1.4.2/share/qutebrowser/scripts/keytester.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/5v2mm13wfwzh719qxc3sskahvfwnq362-qutebrowser-1.4.2/share/qutebrowser/scripts/dictcli.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/5v2mm13wfwzh719qxc3sskahvfwnq362-qutebrowser-1.4.2/share/qutebrowser/scripts/importer.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/5v2mm13wfwzh719qxc3sskahvfwnq362-qutebrowser-1.4.2/share/qutebrowser/scripts/open_url_in_instance.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/5v2mm13wfwzh719qxc3sskahvfwnq362-qutebrowser-1.4.2...
wrapping `/nix/store/5v2mm13wfwzh719qxc3sskahvfwnq362-qutebrowser-1.4.2/bin/.qutebrowser-wrapped'...
postPatchMkspecs
```
