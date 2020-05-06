From: "winterdeaf" <winterdeaf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.sysdig: 0.26.6 -> 0.26.7
Date: Wed, 06 May 2020 14:24:30 +0000
Message-ID: <86918.c624680413@nixpkgs.nixlore.dev>
In-Reply-To: <86918@nixpkgs.nixlore.dev>
References: <86918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86918#issuecomment-624680413
X-GitHub-Login: winterdeaf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-shell -p nixpkgs-review --run "nixpkgs-review pr 86918"`:
```
[19 built, 145 copied (3196.1 MiB), 1365.8 MiB DL]                                                        
https://github.com/NixOS/nixpkgs/pull/86918                                                               
2 packages marked as broken and skipped:
linuxPackages_hardkernel_4_14.sysdig linuxPackages_hardkernel_latest.sysdig                               
                                                     
17 packages built:                                                                                        
linuxPackages-libre.sysdig linuxPackages.sysdig linuxPackages_4_14.sysdig linuxPackages_4_19.sysdig linuxPackages_4_4.sysdig linuxPackages_4_9.sysdig linuxPackages_5_5.sysdig linuxPackages_5_6.sysdig linuxPackages_hardened.sysdig linuxPackages_latest-libre.sysdig linuxPackages_latest_hardened.sysdig linuxPackages_latest_xen_dom0.sysdig linuxPackages_latest_xen_dom0_hardened.sysdig linuxPackages_testing_bcachefs.sysdig linuxPackages_xen_dom0.sysdig linuxPackages_xen_dom0_hardened.sysdig sysdig
```

cc @7c6f434c
