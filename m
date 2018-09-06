From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] worker: 3.15.1 -> 3.15.2
Date: Thu, 06 Sep 2018 14:45:55 +0000
Message-ID: <46155.c419121248@nixpkgs.nixlore.dev>
In-Reply-To: <46155@nixpkgs.nixlore.dev>
References: <46155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46155#issuecomment-419121248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46155&attempt_id=91ee5057-191b-4e6c-9c10-7ed6b9cebeba)

Attempted: worker

Partial log (click to expand)
```
/nix/store/qhfng6pdbh93dqxdxzd490sazprl9acs-worker-3.15.2/share/worker/scripts/aa.pattern_rename.sh: interpreter directive changed from "/bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/qhfng6pdbh93dqxdxzd490sazprl9acs-worker-3.15.2/share/worker/scripts/cd2flac.sh: interpreter directive changed from " /bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/qhfng6pdbh93dqxdxzd490sazprl9acs-worker-3.15.2/share/worker/scripts/cd2mp3.sh: interpreter directive changed from " /bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/qhfng6pdbh93dqxdxzd490sazprl9acs-worker-3.15.2/share/worker/scripts/cd2ogg.sh: interpreter directive changed from " /bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/qhfng6pdbh93dqxdxzd490sazprl9acs-worker-3.15.2/share/worker/scripts/cd2wav.sh: interpreter directive changed from " /bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/qhfng6pdbh93dqxdxzd490sazprl9acs-worker-3.15.2/share/worker/scripts/displaywrapper_worker: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/qhfng6pdbh93dqxdxzd490sazprl9acs-worker-3.15.2/share/worker/scripts/git_modified_files.sh: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/qhfng6pdbh93dqxdxzd490sazprl9acs-worker-3.15.2/share/worker/scripts/xeditor: interpreter directive changed from " /bin/bash" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/bash"
/nix/store/qhfng6pdbh93dqxdxzd490sazprl9acs-worker-3.15.2/share/worker/scripts/xliwrapper_worker: interpreter directive changed from " /bin/sh" to "/nix/store/cblfnvb5rmhd2z231mqasn0brzh1hhv4-bash-4.4-p23/bin/sh"
/nix/store/qhfng6pdbh93dqxdxzd490sazprl9acs-worker-3.15.2
```
