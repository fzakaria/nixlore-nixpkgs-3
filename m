From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mblaze: 0.3.2 -> 0.4
Date: Fri, 24 Aug 2018 07:45:54 +0000
Message-ID: <45555.c415680304@nixpkgs.nixlore.dev>
In-Reply-To: <45555@nixpkgs.nixlore.dev>
References: <45555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45555#issuecomment-415680304
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45555&attempt_id=eafa1057-217f-4561-b250-6b6e447c3126)

Attempted: mblaze

Partial log (click to expand)
```
stripping (with command strip and flags -S) in /nix/store/55gvk6xsfymscn70admmw5wdyn1lc6fg-mblaze-0.4/bin
patching script interpreter paths in /nix/store/55gvk6xsfymscn70admmw5wdyn1lc6fg-mblaze-0.4
/nix/store/55gvk6xsfymscn70admmw5wdyn1lc6fg-mblaze-0.4/bin/museragent: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/55gvk6xsfymscn70admmw5wdyn1lc6fg-mblaze-0.4/bin/mmkdir: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/55gvk6xsfymscn70admmw5wdyn1lc6fg-mblaze-0.4/bin/mquote: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/55gvk6xsfymscn70admmw5wdyn1lc6fg-mblaze-0.4/bin/mless: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/55gvk6xsfymscn70admmw5wdyn1lc6fg-mblaze-0.4/bin/mcom: interpreter directive changed from "/bin/sh" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/55gvk6xsfymscn70admmw5wdyn1lc6fg-mblaze-0.4/bin/mcolor: interpreter directive changed from "/usr/bin/awk -f" to "/nix/store/zdadpaj5z8k9ifkgsc16yvfjn4wdv0r2-gawk-4.2.1/bin/awk -f"
checking for references to /build in /nix/store/55gvk6xsfymscn70admmw5wdyn1lc6fg-mblaze-0.4...
/nix/store/55gvk6xsfymscn70admmw5wdyn1lc6fg-mblaze-0.4
```
