From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] refind: Fix build on i686
Date: Mon, 27 Apr 2015 12:22:58 +0000
Message-ID: <7587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7587
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use the correct linker script filename on i686 to fix this build error:

```
/.../ld: cannot open linker script file /nix/store/...-gnu-efi_3.0u/lib/elf_x86_64_efi.lds: No such file or directory
```

Only compile tested.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7587
base-commit: 3f11a5a0245403336aed8e1abf89149e25ea6e8c
