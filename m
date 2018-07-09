From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: 0.46.1 -> 0.47.0
Date: Mon, 09 Jul 2018 23:09:39 +0000
Message-ID: <42994.c403647901@nixpkgs.nixlore.dev>
In-Reply-To: <42994@nixpkgs.nixlore.dev>
References: <42994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42994#issuecomment-403647901
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42994&attempt_id=3f225ed5-fd03-4435-93ed-bfc81b623611)

Attempted: meson

Partial log (click to expand)
```
cannot build derivation '/nix/store/malrba3pvc34pr1gwcrdp51032ga9s5a-bootstrap_cmds-dev-tools-7.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/wmdv5pip48llbxqgw0lzlmzljwz54ibz-xnu-osx-10.11.6.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/7j9p9iakmm6vqfxzcbzqqp2cx0nz4pny-IOKit-osx-10.11.6.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/6pvrxqyyyh0h6p75ijp0cnvlkmksnw3s-configd-osx-10.8.5.drv': 9 dependencies couldn't be built
cannot build derivation '/nix/store/gjnyp45mydlfrryq44qxhi5wnlxj3lry-python3-3.6.6.drv': 15 dependencies couldn't be built
cannot build derivation '/nix/store/723m67mqz78iz2v3fx0jkd1s551q49pn-hook.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ag9ky3xav7397l9q9gjy52q3x9gi3i6w-python3.6-bootstrapped-pip-10.0.1.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/kj0qi7l7bkbq1snpncr6zmqkyd3qc48q-python3.6-setuptools-39.2.0.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/21l3qj9q5hhdfzg58rj37sc68pjawnh2-meson-0.47.0.drv': 10 dependencies couldn't be built
[31;1merror:[0m build of '/nix/store/21l3qj9q5hhdfzg58rj37sc68pjawnh2-meson-0.47.0.drv' failed
```
