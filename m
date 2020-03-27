From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.qiskit-aer: init at 0.4.1
Date: Fri, 27 Mar 2020 19:49:06 +0000
Message-ID: <80662.r383156417@nixpkgs.nixlore.dev>
In-Reply-To: <80662@nixpkgs.nixlore.dev>
References: <80662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80662#pullrequestreview-383156417
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM

failure from python38Packages.scikit-build failing to build
```
https://github.com/NixOS/nixpkgs/pull/80662
39 package marked as broken and skipped:
clang-sierraHack digitalbitbox gdata-sharp glibcCross linuxPackages_hardkernel_4_14.bcc linuxPackages_hardkernel_4_14.bpftrace linuxPackages_hardkernel_4_14.can-isotp linuxPackages_hardkernel_4_14.chipsec linuxPackages_hardkernel_4_14.digimend linuxPackages_hardkernel_4_14.evdi linuxPackages_hardkernel_4_14.mba6x_bl linuxPackages_hardkernel_4_14.r8125 linuxPackages_hardkernel_4_14.r8168 nix-linter octave-jit octoprint php72Packages-unit.php_excel php72Packages-unit.v8 php72Packages-unit.v8js php72Packages.php_excel php72Packages.v8 php72Packages.v8js php73Packages-unit.php_excel php73Packages-unit.v8 php73Packages.php_excel php73Packages.v8 php74Packages-unit.couchbase php74Packages-unit.pcs php74Packages-unit.php_excel php74Packages-unit.v8 php74Packages.couchbase php74Packages.pcs php74Packages.php_excel php74Packages.v8 python37Packages.pyblock python38Packages.libselinux python38Packages.notify python38Packages.poezio python38Packages.qiskit-ibmq-provider

1 package failed to build:
python38Packages.qiskit-aer

1 package built:
python37Packages.qiskit-aer
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
