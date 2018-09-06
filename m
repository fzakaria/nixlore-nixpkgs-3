From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worker: 3.15.1 -> 3.15.2
Date: Thu, 06 Sep 2018 15:02:58 +0000
Message-ID: <46155.c419127954@nixpkgs.nixlore.dev>
In-Reply-To: <46155@nixpkgs.nixlore.dev>
References: <46155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46155#issuecomment-419127954
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46155&attempt_id=6f066eeb-0ac6-462e-8659-691ee3c80d27)

Attempted: worker

Partial log (click to expand)
```
/nix/store/1fmp5hvcj309s1z452pk2jvvgbsv9ih9-worker-3.15.2/share/worker/scripts/xeditor: interpreter directive changed from " /bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/1fmp5hvcj309s1z452pk2jvvgbsv9ih9-worker-3.15.2/share/worker/scripts/git_modified_files.sh: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
/nix/store/1fmp5hvcj309s1z452pk2jvvgbsv9ih9-worker-3.15.2/share/worker/scripts/cd2wav.sh: interpreter directive changed from " /bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/1fmp5hvcj309s1z452pk2jvvgbsv9ih9-worker-3.15.2/share/worker/scripts/cd2ogg.sh: interpreter directive changed from " /bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/1fmp5hvcj309s1z452pk2jvvgbsv9ih9-worker-3.15.2/share/worker/scripts/cd2mp3.sh: interpreter directive changed from " /bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/1fmp5hvcj309s1z452pk2jvvgbsv9ih9-worker-3.15.2/share/worker/scripts/cd2flac.sh: interpreter directive changed from " /bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/1fmp5hvcj309s1z452pk2jvvgbsv9ih9-worker-3.15.2/share/worker/scripts/aa.pattern_rename.sh: interpreter directive changed from "/bin/bash" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/bash"
/nix/store/1fmp5hvcj309s1z452pk2jvvgbsv9ih9-worker-3.15.2/share/worker/scripts/displaywrapper_worker: interpreter directive changed from " /bin/sh" to "/nix/store/fqm2x6kiay1q4vg7pqp4wp17bdijlyc3-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/1fmp5hvcj309s1z452pk2jvvgbsv9ih9-worker-3.15.2...
/nix/store/1fmp5hvcj309s1z452pk2jvvgbsv9ih9-worker-3.15.2
```
