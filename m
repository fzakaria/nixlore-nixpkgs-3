From: "shmish111" <shmish111@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dd-agent doesn't allow many config options
Date: Wed, 23 May 2018 10:38:03 +0000
Message-ID: <40980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40980
X-GitHub-Login: shmish111
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I need my dd-agent config to have `non_local_traffic: yes` but https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/monitoring/dd-agent/dd-agent.nix#L8 only allows overriding of some specific options. Looks from history that there used to be an option to add lines but it has been removed. This means for one thing that I can't access dogstatsd from docker containers :-(

### Steps to reproduce



## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40980
