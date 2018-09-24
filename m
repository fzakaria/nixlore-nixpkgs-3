From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eiskaltdcpp: mark linux only
Date: Mon, 24 Sep 2018 12:32:22 +0000
Message-ID: <47148.c423958616@nixpkgs.nixlore.dev>
In-Reply-To: <47148@nixpkgs.nixlore.dev>
References: <47148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47148#issuecomment-423958616
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47148&attempt_id=911b35af-9bae-48ec-9049-b1cfbfa69ec0)

Attempted: eiskaltdcpp

Partial log (click to expand)
```
/nix/store/0rpq2ijdilghp0z8wbva66vm2lka0jpy-eiskaltdcpp-2.2.10/share/eiskaltdcpp/update_geoip: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/0rpq2ijdilghp0z8wbva66vm2lka0jpy-eiskaltdcpp-2.2.10/share/eiskaltdcpp/examples/amr.en_US.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/0rpq2ijdilghp0z8wbva66vm2lka0jpy-eiskaltdcpp-2.2.10/share/eiskaltdcpp/examples/mod.amarok.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/0rpq2ijdilghp0z8wbva66vm2lka0jpy-eiskaltdcpp-2.2.10/share/eiskaltdcpp/examples/deadbeef.ru_RU.UTF-8.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/0rpq2ijdilghp0z8wbva66vm2lka0jpy-eiskaltdcpp-2.2.10/share/eiskaltdcpp/examples/mpc.en_US.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/0rpq2ijdilghp0z8wbva66vm2lka0jpy-eiskaltdcpp-2.2.10/share/eiskaltdcpp/examples/rhythmbox.en_US.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/0rpq2ijdilghp0z8wbva66vm2lka0jpy-eiskaltdcpp-2.2.10/share/eiskaltdcpp/examples/qmmp.ru_RU.UTF-8.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/0rpq2ijdilghp0z8wbva66vm2lka0jpy-eiskaltdcpp-2.2.10/share/eiskaltdcpp/examples/mpris_now_playing.en_US.sh: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/0rpq2ijdilghp0z8wbva66vm2lka0jpy-eiskaltdcpp-2.2.10/share/eiskaltdcpp/examples/audacious.en_US.sh: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/0rpq2ijdilghp0z8wbva66vm2lka0jpy-eiskaltdcpp-2.2.10...
```
