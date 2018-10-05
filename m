From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: 2.16.4 -> 2.16.5 (CVE-2018-17456)
Date: Fri, 05 Oct 2018 19:17:49 +0000
Message-ID: <47926.c427471880@nixpkgs.nixlore.dev>
In-Reply-To: <47926@nixpkgs.nixlore.dev>
References: <47926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47926#issuecomment-427471880
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47926&attempt_id=cc8f5e59-c2af-45b4-b71d-a7749283881d)

Attempted: git

Partial log (click to expand)
```
/nix/store/5fi4hkxcrh0s0ayf948k2qlf5nyx59zx-git-2.16.5/share/git/contrib/convert-grafts-to-replace-refs.sh: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/5fi4hkxcrh0s0ayf948k2qlf5nyx59zx-git-2.16.5/share/git/contrib/contacts/git-contacts: interpreter directive changed from "/usr/bin/perl" to "/nix/store/l77x5q2wlgyklkgbd6x9ngyzpkb3k8i1-perl-5.24.3/bin/perl"
/nix/store/5fi4hkxcrh0s0ayf948k2qlf5nyx59zx-git-2.16.5/share/git/contrib/buildsystems/parse.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/l77x5q2wlgyklkgbd6x9ngyzpkb3k8i1-perl-5.24.3/bin/perl -w"
/nix/store/5fi4hkxcrh0s0ayf948k2qlf5nyx59zx-git-2.16.5/share/git/contrib/buildsystems/generate: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/l77x5q2wlgyklkgbd6x9ngyzpkb3k8i1-perl-5.24.3/bin/perl -w"
/nix/store/5fi4hkxcrh0s0ayf948k2qlf5nyx59zx-git-2.16.5/share/git/contrib/buildsystems/engine.pl: interpreter directive changed from "/usr/bin/perl -w" to "/nix/store/l77x5q2wlgyklkgbd6x9ngyzpkb3k8i1-perl-5.24.3/bin/perl -w"
/nix/store/5fi4hkxcrh0s0ayf948k2qlf5nyx59zx-git-2.16.5/share/git-core/templates/hooks/fsmonitor-watchman.sample: interpreter directive changed from "/usr/bin/perl" to "/nix/store/l77x5q2wlgyklkgbd6x9ngyzpkb3k8i1-perl-5.24.3/bin/perl"
/nix/store/5fi4hkxcrh0s0ayf948k2qlf5nyx59zx-git-2.16.5/libexec/git-core/git-subtree: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
/nix/store/5fi4hkxcrh0s0ayf948k2qlf5nyx59zx-git-2.16.5/libexec/git-core/git-gui--askpass: interpreter directive changed from "/bin/sh" to "/nix/store/i7pgaclm3qrcm9gpqxb5mbw9wsn7prd0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/5fi4hkxcrh0s0ayf948k2qlf5nyx59zx-git-2.16.5...
/nix/store/5fi4hkxcrh0s0ayf948k2qlf5nyx59zx-git-2.16.5
```
