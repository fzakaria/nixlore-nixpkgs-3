From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openrazer: 2.6.0 -> 2.7.0
Date: Mon, 03 Feb 2020 18:00:17 +0000
Message-ID: <78939.r352449248@nixpkgs.nixlore.dev>
In-Reply-To: <78939@nixpkgs.nixlore.dev>
References: <78939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78939#pullrequestreview-352449248
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
diff LGTM (probably should have left it as a separate commit, got confused on which files were being edited)

```
[0/15 built, 7/0/14 copied (133.2/1271.8 MiB), 110.1/588.4 MiB DL] fetc[8 built, 14 copied (1271.7 MiB), 588.4 MiB DL]
https://github.com/NixOS/nixpkgs/pull/78939
2 package marked as broken and skipped:
linuxPackages_hardkernel_4_14.openrazer linuxPackages_hardkernel_latest.openrazer

1 package blacklisted:
tests.nixos-functions.nixos-test

18 package built:
linuxPackages-libre.openrazer linuxPackages.openrazer linuxPackages_4_14.openrazer linuxPackages_4_19.openrazer linuxPackages_4_4.openrazer linuxPackages_4_9.openrazer linuxPackages_5_5.openrazer linuxPackages_hardened.openrazer linuxPackages_latest-libre.openrazer linuxPackages_latest_hardened.openrazer linuxPackages_latest_xen_dom0.openrazer linuxPackages_testing_bcachefs.openrazer linuxPackages_testing_hardened.openrazer linuxPackages_xen_dom0.openrazer openrazer-daemon python37Packages.openrazer python38Packages.openrazer python38Packages.openrazer-daemon
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
