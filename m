From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worker: 3.15.0 -> 3.15.1
Date: Sun, 20 May 2018 17:23:49 +0000
Message-ID: <40820.c390497609@nixpkgs.nixlore.dev>
In-Reply-To: <40820@nixpkgs.nixlore.dev>
References: <40820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40820#issuecomment-390497609
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40820&attempt_id=2a2df00b-7a1b-4b7a-9d52-afabe0f20760)

Attempted: worker

Partial log (click to expand)
```
/nix/store/aw4nqsd3vhmkr06zwk72sgy3g32lqk1j-worker-3.15.1/share/worker/scripts/aa.pattern_rename.sh: interpreter directive changed from "/bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/aw4nqsd3vhmkr06zwk72sgy3g32lqk1j-worker-3.15.1/share/worker/scripts/cd2flac.sh: interpreter directive changed from " /bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/aw4nqsd3vhmkr06zwk72sgy3g32lqk1j-worker-3.15.1/share/worker/scripts/cd2mp3.sh: interpreter directive changed from " /bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/aw4nqsd3vhmkr06zwk72sgy3g32lqk1j-worker-3.15.1/share/worker/scripts/cd2ogg.sh: interpreter directive changed from " /bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/aw4nqsd3vhmkr06zwk72sgy3g32lqk1j-worker-3.15.1/share/worker/scripts/cd2wav.sh: interpreter directive changed from " /bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/aw4nqsd3vhmkr06zwk72sgy3g32lqk1j-worker-3.15.1/share/worker/scripts/displaywrapper_worker: interpreter directive changed from " /bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/aw4nqsd3vhmkr06zwk72sgy3g32lqk1j-worker-3.15.1/share/worker/scripts/git_modified_files.sh: interpreter directive changed from " /bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/aw4nqsd3vhmkr06zwk72sgy3g32lqk1j-worker-3.15.1/share/worker/scripts/xeditor: interpreter directive changed from " /bin/bash" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/bash"
/nix/store/aw4nqsd3vhmkr06zwk72sgy3g32lqk1j-worker-3.15.1/share/worker/scripts/xliwrapper_worker: interpreter directive changed from " /bin/sh" to "/nix/store/r8bx3qf1bpncb14i9gzma4vr089pc3pv-bash-4.4-p19/bin/sh"
/nix/store/aw4nqsd3vhmkr06zwk72sgy3g32lqk1j-worker-3.15.1
```
