From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: 2.7.0 -> 2.8.0
Date: Tue, 27 Feb 2018 11:49:12 +0000
Message-ID: <35731.c368848604@nixpkgs.nixlore.dev>
In-Reply-To: <35731@nixpkgs.nixlore.dev>
References: <35731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35731#issuecomment-368848604
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35731&attempt_id=a6699fcc-8f0f-40fa-b09c-9e49ea768c0d)

Partial log (click to expand)
```
cannot build derivation ‘/nix/store/ig4qiq6kn0r80jh43p97bdxbf0yhw6yz-ronn-gems.drv’: 10 dependencies couldn't be built
cannot build derivation ‘/nix/store/lm291sjh8wmm6z22cg0nx83526pn6na8-shadow-4.5.drv’: 11 dependencies couldn't be built
cannot build derivation ‘/nix/store/klsbiwvywrw745w77iagkhn7wcl4c4sy-ronn-0.7.3.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/mqfivkaj7mca7if9p0r0ryz2kkyrma57-util-linux-2.31.1.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/n5lqvc2ibzmn5iav4q9s410zmyyi7qh8-glib-2.54.3.drv’: 11 dependencies couldn't be built
cannot build derivation ‘/nix/store/qg7bhv9n47d521mr754p0kcicpwc1h01-libidn2-2.0.4.drv’: 5 dependencies couldn't be built
cannot build derivation ‘/nix/store/4lsmpkdb4qxmlxjj385v2p2xkgwnjibf-systemd-237.drv’: 40 dependencies couldn't be built
cannot build derivation ‘/nix/store/5cv5di6f5iivmsp28qa515san86cpnv5-util-linux-2.31.1.drv’: 8 dependencies couldn't be built
cannot build derivation ‘/nix/store/zc184pvs3zwkps00xwb9wf0hv1ljsmq7-http-parser-2.8.0.drv’: 5 dependencies couldn't be built
error: build of ‘/nix/store/zc184pvs3zwkps00xwb9wf0hv1ljsmq7-http-parser-2.8.0.drv’ failed
```
