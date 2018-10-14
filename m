From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman: 2.1.24 -> 2.1.29
Date: Sun, 14 Oct 2018 12:34:50 +0000
Message-ID: <48396.c429622827@nixpkgs.nixlore.dev>
In-Reply-To: <48396@nixpkgs.nixlore.dev>
References: <48396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48396#issuecomment-429622827
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48396&attempt_id=3371ebc5-455f-4368-b4a0-84fcd305a036)

Attempted: mailman

Partial log (click to expand)
```
shrinking /nix/store/g548sigyazmca3lfm0xx9wdfvlsk20bk-mailman-2.1.29/cgi-bin/admindb.cgi
strip is /nix/store/p9akxn2sfy4wkhqdqa3li97pc6jaz3r1-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/g548sigyazmca3lfm0xx9wdfvlsk20bk-mailman-2.1.29/bin
patching script interpreter paths in /nix/store/g548sigyazmca3lfm0xx9wdfvlsk20bk-mailman-2.1.29
/nix/store/g548sigyazmca3lfm0xx9wdfvlsk20bk-mailman-2.1.29/tests/fblast.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/hvpq9zrxxxmwqdqmzsvff0c494wrz3gy-python-2.7.15/bin/python"
/nix/store/g548sigyazmca3lfm0xx9wdfvlsk20bk-mailman-2.1.29/tests/onebounce.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/hvpq9zrxxxmwqdqmzsvff0c494wrz3gy-python-2.7.15/bin/python"
/nix/store/g548sigyazmca3lfm0xx9wdfvlsk20bk-mailman-2.1.29/scripts/mailman: interpreter directive changed from "/bin/sh" to "/nix/store/dsyc1z7ck08ga7l0b1jcxx35wj69qcii-bash-4.4-p23/bin/sh"
/nix/store/g548sigyazmca3lfm0xx9wdfvlsk20bk-mailman-2.1.29/bin/msgfmt.py: interpreter directive changed from " /usr/bin/env python" to "/nix/store/hvpq9zrxxxmwqdqmzsvff0c494wrz3gy-python-2.7.15/bin/python"
checking for references to /build in /nix/store/g548sigyazmca3lfm0xx9wdfvlsk20bk-mailman-2.1.29...
/nix/store/g548sigyazmca3lfm0xx9wdfvlsk20bk-mailman-2.1.29
```
