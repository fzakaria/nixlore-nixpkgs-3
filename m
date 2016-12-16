From: "fubarbaz" <fubarbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [16.09 channel, docker] docker broken, cp: cannot overwrite directory 'layer/bin' with non-directory
Date: Fri, 16 Dec 2016 14:56:33 +0000
Message-ID: <21206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21206
X-GitHub-Login: fubarbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
building path(s) ‘/nix/store/bpdrzizkxcgimi2nhs54q2bzgrva71ws-docker-layer’
Formatting '/nix/store/bpdrzizkxcgimi2nhs54q2bzgrva71ws-docker-layer/disk-image.qcow2', fmt=qcow2 size=1073741824 encryption=off cluster_size=65536 lazy_refcounts=off refcount_bits=16
loading kernel modules...
mounting Nix store...
mounting host's temporary directory...
starting stage 2 (/nix/store/4zf19rzg77s3252w9fk0n0dfddrbq9fw-vm-run-stage2)
mke2fs 1.43.3 (04-Sep-2016)
Creating filesystem with 262144 4k blocks and 65536 inodes
Filesystem UUID: 18f57667-4be9-4a33-8517-9360d6489dc5
Superblock backups stored on blocks: 
        32768, 98304, 163840, 229376

Allocating group tables: done                            
Writing inode tables: done                            
Writing superblocks and filesystem accounting information: done

Adding contents
cp: cannot overwrite directory 'layer/bin' with non-directory
[    1.834071] reboot: Power down
```
git version: `81428dd022c26764e9066d381ece90b1e88bd0d2`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21206
