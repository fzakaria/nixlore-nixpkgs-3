From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] qutebrowser: fix CVE-2018-10895
Date: Wed, 11 Jul 2018 16:45:20 +0000
Message-ID: <43368.c404236453@nixpkgs.nixlore.dev>
In-Reply-To: <43368@nixpkgs.nixlore.dev>
References: <43368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43368#issuecomment-404236453
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43368&attempt_id=e9911119-1c69-4922-935a-6730753a475d)

Attempted: qutebrowser

Partial log (click to expand)
```
/nix/store/ncmpziha9xsdx1h046098s1pd34xp2n0-qutebrowser-1.3.3/share/qutebrowser/userscripts/cast: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/ncmpziha9xsdx1h046098s1pd34xp2n0-qutebrowser-1.3.3/share/qutebrowser/userscripts/readability: interpreter directive changed from "/usr/bin/env python" to "/nix/store/gxay7sx4jv1l69kcif1vw6vb28fsciws-python3-3.6.5/bin/python"
/nix/store/ncmpziha9xsdx1h046098s1pd34xp2n0-qutebrowser-1.3.3/share/qutebrowser/scripts/dictcli.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/gxay7sx4jv1l69kcif1vw6vb28fsciws-python3-3.6.5/bin/python3"
/nix/store/ncmpziha9xsdx1h046098s1pd34xp2n0-qutebrowser-1.3.3/share/qutebrowser/scripts/keytester.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/gxay7sx4jv1l69kcif1vw6vb28fsciws-python3-3.6.5/bin/python3"
/nix/store/ncmpziha9xsdx1h046098s1pd34xp2n0-qutebrowser-1.3.3/share/qutebrowser/scripts/open_url_in_instance.sh: interpreter directive changed from "/bin/bash" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/bash"
/nix/store/ncmpziha9xsdx1h046098s1pd34xp2n0-qutebrowser-1.3.3/share/qutebrowser/scripts/importer.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/gxay7sx4jv1l69kcif1vw6vb28fsciws-python3-3.6.5/bin/python3"
checking for references to /build in /nix/store/ncmpziha9xsdx1h046098s1pd34xp2n0-qutebrowser-1.3.3...
wrapping `/nix/store/ncmpziha9xsdx1h046098s1pd34xp2n0-qutebrowser-1.3.3/bin/.qutebrowser-wrapped'...
postPatchMkspecs
/nix/store/ncmpziha9xsdx1h046098s1pd34xp2n0-qutebrowser-1.3.3
```
