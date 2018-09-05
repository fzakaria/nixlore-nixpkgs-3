From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qutebrowser: patch scripts
Date: Wed, 05 Sep 2018 17:01:42 +0000
Message-ID: <37316.c418805484@nixpkgs.nixlore.dev>
In-Reply-To: <37316@nixpkgs.nixlore.dev>
References: <37316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37316#issuecomment-418805484
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37316&attempt_id=b68956f9-9c90-45e1-a18b-d3960beb84eb)

Attempted: qutebrowser

Partial log (click to expand)
```
/nix/store/7nr8cwg75hjjikaydg0hvrv7hg7digk5-qutebrowser-1.4.2/share/qutebrowser/userscripts/cast: interpreter directive changed from "/usr/bin/env bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/7nr8cwg75hjjikaydg0hvrv7hg7digk5-qutebrowser-1.4.2/share/qutebrowser/userscripts/readability: interpreter directive changed from "/usr/bin/env python" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python"
/nix/store/7nr8cwg75hjjikaydg0hvrv7hg7digk5-qutebrowser-1.4.2/share/qutebrowser/scripts/dictcli.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/7nr8cwg75hjjikaydg0hvrv7hg7digk5-qutebrowser-1.4.2/share/qutebrowser/scripts/keytester.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
/nix/store/7nr8cwg75hjjikaydg0hvrv7hg7digk5-qutebrowser-1.4.2/share/qutebrowser/scripts/open_url_in_instance.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/7nr8cwg75hjjikaydg0hvrv7hg7digk5-qutebrowser-1.4.2/share/qutebrowser/scripts/importer.py: interpreter directive changed from "/usr/bin/env python3" to "/nix/store/hy65mn4wjswqih75gfr6g4q3xgqdm325-python3-3.6.6/bin/python3"
checking for references to /build in /nix/store/7nr8cwg75hjjikaydg0hvrv7hg7digk5-qutebrowser-1.4.2...
wrapping `/nix/store/7nr8cwg75hjjikaydg0hvrv7hg7digk5-qutebrowser-1.4.2/bin/.qutebrowser-wrapped'...
postPatchMkspecs
/nix/store/7nr8cwg75hjjikaydg0hvrv7hg7digk5-qutebrowser-1.4.2
```
