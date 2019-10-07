From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] multipath-tools: 0.8.2 -> 0.8.3
Date: Mon, 07 Oct 2019 22:08:02 +0000
Message-ID: <70664.r298439396@nixpkgs.nixlore.dev>
In-Reply-To: <70664@nixpkgs.nixlore.dev>
References: <70664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70664#pullrequestreview-298439396
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
executables still seem to work

```
[25 built, 267 copied (4179.3 MiB), 618.4 MiB DL]
https://github.com/NixOS/nixpkgs/pull/70664
6 package are marked as broken and were skipped:
python27Packages.nixpart python37Packages.blivet python37Packages.nixpart xenPackages.xen_4_5-light xenPackages.xen_4_5-slim xenPackages.xen_4_5-vanilla

20 package were build:
gnome3.gnome-boxes libguestfs libguestfs-with-appliance libvmi multipath-tools python27Packages.blivet python27Packages.guestfs python37Packages.guestfs qemu_xen qemu_xen-light qemu_xen_4_10 qemu_xen_4_10-light qubes-core-vchan-xen vagrant xen xen-light xen-slim xen_4_10-light xen_4_10-slim xen_4_10
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
