From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] byobu: 5.125 -> 5.127
Date: Fri, 17 Aug 2018 13:53:17 +0000
Message-ID: <45261.c413873104@nixpkgs.nixlore.dev>
In-Reply-To: <45261@nixpkgs.nixlore.dev>
References: <45261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45261#issuecomment-413873104
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45261&attempt_id=ed120476-0f34-4c28-bbd5-b23c4370ffed)

Attempted: byobu

Partial log (click to expand)
```
/nix/store/d83fzclnxzr37an33j25c3rh6q8npda7-byobu-5.127/lib/byobu/time_binary: interpreter directive changed from "/bin/bash -e" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash -e"
/nix/store/d83fzclnxzr37an33j25c3rh6q8npda7-byobu-5.127/lib/byobu/time_utc: interpreter directive changed from "/bin/sh -e" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh -e"
/nix/store/d83fzclnxzr37an33j25c3rh6q8npda7-byobu-5.127/lib/byobu/trash: interpreter directive changed from "/bin/sh -e" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh -e"
/nix/store/d83fzclnxzr37an33j25c3rh6q8npda7-byobu-5.127/lib/byobu/updates_available: interpreter directive changed from "/bin/sh -e" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh -e"
/nix/store/d83fzclnxzr37an33j25c3rh6q8npda7-byobu-5.127/lib/byobu/uptime: interpreter directive changed from "/bin/sh -e" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh -e"
/nix/store/d83fzclnxzr37an33j25c3rh6q8npda7-byobu-5.127/lib/byobu/users: interpreter directive changed from "/bin/sh -e" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh -e"
/nix/store/d83fzclnxzr37an33j25c3rh6q8npda7-byobu-5.127/lib/byobu/whoami: interpreter directive changed from "/bin/sh -e" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh -e"
/nix/store/d83fzclnxzr37an33j25c3rh6q8npda7-byobu-5.127/lib/byobu/wifi_quality: interpreter directive changed from "/bin/sh -e" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/sh -e"
/nix/store/d83fzclnxzr37an33j25c3rh6q8npda7-byobu-5.127/share/byobu/tests/byobu-time-notifications: interpreter directive changed from "/bin/bash" to "/nix/store/hp9yq2m1i066irvasv20zr2lmj54fk9h-bash-4.4-p23/bin/bash"
/nix/store/d83fzclnxzr37an33j25c3rh6q8npda7-byobu-5.127
```
