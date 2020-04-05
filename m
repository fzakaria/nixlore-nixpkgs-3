From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hashi-ui: init at 1.3.8
Date: Sun, 05 Apr 2020 00:41:21 +0000
Message-ID: <84286.r387770820@nixpkgs.nixlore.dev>
In-Reply-To: <84286@nixpkgs.nixlore.dev>
References: <84286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84286#pullrequestreview-387770820
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Assuming nobody else comes along and requests additional changes, LGTM. Binary runs, displays some info, and exits (because it wants Consul and/or Nomad, which I don't have).

```
https://github.com/NixOS/nixpkgs/pull/84286
20 package marked as broken and skipped:
clang-sierraHack digitalbitbox glibcCross iterm2 linuxPackages_4_4.evdi linuxPackages_hardkernel_4_14.bcc linuxPackages_hardkernel_4_14.bpftrace linuxPackages_hardkernel_4_14.can-isotp linuxPackages_hardkernel_4_14.digimend linuxPackages_hardkernel_4_14.evdi linuxPackages_hardkernel_4_14.mba6x_bl linuxPackages_hardkernel_4_14.nvidia_x11 linuxPackages_hardkernel_4_14.nvidia_x11_legacy390 linuxPackages_hardkernel_4_14.nvidiabl php74Packages.pcs python27Packages.caffe python27Packages.flitBuildHook python37Packages.nixpart python38Packages.libselinux python38Packages.nixpart

1 package built:
hashi-ui
```

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
