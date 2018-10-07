From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-googlecloudprint: init at 20160502
Date: Sun, 07 Oct 2018 13:17:57 +0000
Message-ID: <48002.c427652846@nixpkgs.nixlore.dev>
In-Reply-To: <48002@nixpkgs.nixlore.dev>
References: <48002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48002#issuecomment-427652846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48002&attempt_id=f5e93cb3-d819-4a31-8d5a-a5d2f94e0e1f)

Attempted: cups-googlecloudprint

Partial log (click to expand)
```
/nix/store/anzl3xx9mxq460w9disj6r7cb21my7j3-cups-googlecloudprint-20160502/share/cloudprint-cups/refreshtokens.py: interpreter directive changed from " /bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/anzl3xx9mxq460w9disj6r7cb21my7j3-cups-googlecloudprint-20160502/share/cloudprint-cups/listcloudprinters.py: interpreter directive changed from " /bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/anzl3xx9mxq460w9disj6r7cb21my7j3-cups-googlecloudprint-20160502/share/cloudprint-cups/dynamicppd.py: interpreter directive changed from " /bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/anzl3xx9mxq460w9disj6r7cb21my7j3-cups-googlecloudprint-20160502/share/cloudprint-cups/deleteaccount.py: interpreter directive changed from " /bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/anzl3xx9mxq460w9disj6r7cb21my7j3-cups-googlecloudprint-20160502/share/cloudprint-cups/backend.py: interpreter directive changed from " /bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/anzl3xx9mxq460w9disj6r7cb21my7j3-cups-googlecloudprint-20160502/share/cloudprint-cups/testing/listdrivefiles.py: interpreter directive changed from " /bin/sh" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/sh"
/nix/store/anzl3xx9mxq460w9disj6r7cb21my7j3-cups-googlecloudprint-20160502/share/cloudprint-cups/testing/remove-test.sh: interpreter directive changed from " /bin/bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
/nix/store/anzl3xx9mxq460w9disj6r7cb21my7j3-cups-googlecloudprint-20160502/share/cloudprint-cups/testing/full-test.sh: interpreter directive changed from " /bin/bash" to "/nix/store/017xymp5i03qzigafnfx7sgf6602gmzq-bash-4.4-p23/bin/bash"
checking for references to /build in /nix/store/anzl3xx9mxq460w9disj6r7cb21my7j3-cups-googlecloudprint-20160502...
/nix/store/anzl3xx9mxq460w9disj6r7cb21my7j3-cups-googlecloudprint-20160502
```
