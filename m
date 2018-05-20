From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worker: 3.15.0 -> 3.15.1
Date: Sun, 20 May 2018 17:22:11 +0000
Message-ID: <40820.c390497514@nixpkgs.nixlore.dev>
In-Reply-To: <40820@nixpkgs.nixlore.dev>
References: <40820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40820#issuecomment-390497514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40820&attempt_id=af940f58-6aa5-4e73-b5f4-52ae77ca3f5f)

Attempted: worker

Partial log (click to expand)
```
/nix/store/m3af3zhrxravdkwq8fcsgqrqyywfbl20-worker-3.15.1/share/worker/scripts/displaywrapper_worker: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/m3af3zhrxravdkwq8fcsgqrqyywfbl20-worker-3.15.1/share/worker/scripts/aa.pattern_rename.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/m3af3zhrxravdkwq8fcsgqrqyywfbl20-worker-3.15.1/share/worker/scripts/cd2flac.sh: interpreter directive changed from " /bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/m3af3zhrxravdkwq8fcsgqrqyywfbl20-worker-3.15.1/share/worker/scripts/cd2mp3.sh: interpreter directive changed from " /bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/m3af3zhrxravdkwq8fcsgqrqyywfbl20-worker-3.15.1/share/worker/scripts/cd2ogg.sh: interpreter directive changed from " /bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/m3af3zhrxravdkwq8fcsgqrqyywfbl20-worker-3.15.1/share/worker/scripts/cd2wav.sh: interpreter directive changed from " /bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/m3af3zhrxravdkwq8fcsgqrqyywfbl20-worker-3.15.1/share/worker/scripts/git_modified_files.sh: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
/nix/store/m3af3zhrxravdkwq8fcsgqrqyywfbl20-worker-3.15.1/share/worker/scripts/xeditor: interpreter directive changed from " /bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
/nix/store/m3af3zhrxravdkwq8fcsgqrqyywfbl20-worker-3.15.1/share/worker/scripts/xliwrapper_worker: interpreter directive changed from " /bin/sh" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/sh"
checking for references to /build in /nix/store/m3af3zhrxravdkwq8fcsgqrqyywfbl20-worker-3.15.1...
```
