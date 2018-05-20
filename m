From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worker: 3.15.0 -> 3.15.1
Date: Sun, 20 May 2018 17:40:10 +0000
Message-ID: <40820.c390498610@nixpkgs.nixlore.dev>
In-Reply-To: <40820@nixpkgs.nixlore.dev>
References: <40820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40820#issuecomment-390498610
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40820&attempt_id=be09898b-72fd-49ce-a8e9-704694e7df38)

Attempted: worker

Partial log (click to expand)
```
/nix/store/vzwypzdzjkqx7x55g22x816ngdm98zk0-worker-3.15.1/share/worker/scripts/xeditor: interpreter directive changed from " /bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/vzwypzdzjkqx7x55g22x816ngdm98zk0-worker-3.15.1/share/worker/scripts/git_modified_files.sh: interpreter directive changed from " /bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
/nix/store/vzwypzdzjkqx7x55g22x816ngdm98zk0-worker-3.15.1/share/worker/scripts/cd2wav.sh: interpreter directive changed from " /bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/vzwypzdzjkqx7x55g22x816ngdm98zk0-worker-3.15.1/share/worker/scripts/cd2ogg.sh: interpreter directive changed from " /bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/vzwypzdzjkqx7x55g22x816ngdm98zk0-worker-3.15.1/share/worker/scripts/cd2mp3.sh: interpreter directive changed from " /bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/vzwypzdzjkqx7x55g22x816ngdm98zk0-worker-3.15.1/share/worker/scripts/cd2flac.sh: interpreter directive changed from " /bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/vzwypzdzjkqx7x55g22x816ngdm98zk0-worker-3.15.1/share/worker/scripts/aa.pattern_rename.sh: interpreter directive changed from "/bin/bash" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/bash"
/nix/store/vzwypzdzjkqx7x55g22x816ngdm98zk0-worker-3.15.1/share/worker/scripts/displaywrapper_worker: interpreter directive changed from " /bin/sh" to "/nix/store/l4w7xwjy2nmk31fl5kgyy7gg8z7l9n8z-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/vzwypzdzjkqx7x55g22x816ngdm98zk0-worker-3.15.1...
/nix/store/vzwypzdzjkqx7x55g22x816ngdm98zk0-worker-3.15.1
```
