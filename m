From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dasm: init at 2.20.13
Date: Thu, 09 Apr 2020 02:26:22 +0000
Message-ID: <84739.r390451616@nixpkgs.nixlore.dev>
In-Reply-To: <84739@nixpkgs.nixlore.dev>
References: <84739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84739#pullrequestreview-390451616
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGT my untrained eye! Even ran a little test program and it compiles/runs fine. Should be good to go, assuming nobody has more nits! Though it might take a bit to get merged; be patient, ~~bug somebody on IRC,~~ or post in the Discourse thread for reviewed PRs: https://discourse.nixos.org/t/prs-already-reviewed/2617

```
[3 built, 0.0 MiB DL]
https://github.com/NixOS/nixpkgs/pull/84739
32 package marked as broken and skipped:
clang-sierraHack digitalbitbox gdata-sharp iterm2 linuxPackages_4_4.evdi linuxPackages_hardkernel_4_
14.bcc linuxPackages_hardkernel_4_14.bpftrace linuxPackages_hardkernel_4_14.can-isotp linuxPackages_
hardkernel_4_14.chipsec linuxPackages_hardkernel_4_14.digimend linuxPackages_hardkernel_4_14.evdi li
nuxPackages_hardkernel_4_14.mba6x_bl linuxPackages_hardkernel_4_14.nvidia_x11 linuxPackages_hardkern
el_4_14.nvidia_x11_legacy390 linuxPackages_hardkernel_4_14.prl-tools nix-linter octave-jit octoprint
 php73Extensions.zmq php74Extensions.couchbase php74Extensions.pcs php74Extensions.pthreads php74Ext
ensions.zmq python27Packages.caffe python27Packages.habanero python27Packages.handout python27Packag
es.hass-nabucasa python37Packages.nixpart python38Packages.libselinux python38Packages.nixpart pytho
n38Packages.poezio python38Packages.pyblock

1 package built:
dasm
```

---

Test program:

```asm
str set "Hello Nix!"
 echo str
```

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
