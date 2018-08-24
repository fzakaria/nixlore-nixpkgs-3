From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] munin: fix build
Date: Fri, 24 Aug 2018 23:16:56 +0000
Message-ID: <45610.c415906135@nixpkgs.nixlore.dev>
In-Reply-To: <45610@nixpkgs.nixlore.dev>
References: <45610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45610#issuecomment-415906135
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45610&attempt_id=65359bac-f043-4364-97a5-8309c9056b33)

Attempted: munin

Partial log (click to expand)
```
/nix/store/dn3p0i7j3k1igcs5fb94mjkw108bvms3-munin-2.0.37/lib/plugins/digitemp_: interpreter directive changed from "" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/dn3p0i7j3k1igcs5fb94mjkw108bvms3-munin-2.0.37/lib/plugins/perdition: interpreter directive changed from "" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
/nix/store/dn3p0i7j3k1igcs5fb94mjkw108bvms3-munin-2.0.37/lib/plugins/if_: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/dn3p0i7j3k1igcs5fb94mjkw108bvms3-munin-2.0.37/lib/plugins/vserver_loadavg: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/dn3p0i7j3k1igcs5fb94mjkw108bvms3-munin-2.0.37/bin/munin-check: interpreter directive changed from "/bin/bash" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/bash"
/nix/store/dn3p0i7j3k1igcs5fb94mjkw108bvms3-munin-2.0.37/bin/munin-cron: interpreter directive changed from "" to "/nix/store/czx8vkrb9jdgjyz8qfksh10vrnqa723l-bash-4.4-p23/bin/sh"
checking for references to /build in /nix/store/dn3p0i7j3k1igcs5fb94mjkw108bvms3-munin-2.0.37...
moving /nix/store/dn3p0i7j3k1igcs5fb94mjkw108bvms3-munin-2.0.37/sbin/* to /nix/store/dn3p0i7j3k1igcs5fb94mjkw108bvms3-munin-2.0.37/bin
Removing references to /usr/{bin,sbin}/ from munin plugins...
/nix/store/dn3p0i7j3k1igcs5fb94mjkw108bvms3-munin-2.0.37
```
