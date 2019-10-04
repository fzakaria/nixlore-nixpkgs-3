From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: apply patch for CVE-2019-13164 [19.09]
Date: Fri, 04 Oct 2019 06:01:04 +0000
Message-ID: <70269.r297275743@nixpkgs.nixlore.dev>
In-Reply-To: <70269@nixpkgs.nixlore.dev>
References: <70269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70269#pullrequestreview-297275743
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-review` passes on NixOS
diff LGTM
executables still seem to work

```
[23 built, 229 copied (1639.5 MiB), 355.6 MiB DL]
https://github.com/NixOS/nixpkgs/pull/70269
18 package were build:
aqemu cloud-init cloud-utils libguestfs libguestfs-with-appliance memtest86-efi minikube out-of-tree python27Packages.guestfs python37Packages.guestfs qemu qemu_kvm qemu_test qemu_xen qemu_xen-light qemu_xen_4_10 qemu_xen_4_10-light vagrant
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
