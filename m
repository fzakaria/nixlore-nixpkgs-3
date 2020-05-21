From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] virtualisation: add vmware-image
Date: Thu, 21 May 2020 01:37:44 +0000
Message-ID: <88474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88474
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Add `vmware-image` to enable generation of VMDK images using `qemu-img`.

###### Things done
- Add `vmware-image` to `virtualisation` modules
- Add `compat6` option to `vmware-image`
- Add `subformat` option to `vmware-image`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88474
base-commit: 9caecc8bc5e859dbf3825068e5aadf6e132f9c2a
