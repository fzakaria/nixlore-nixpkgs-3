From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux: add config options needed for a Bay Trail Chromebook
Date: Fri, 16 Oct 2015 10:56:31 +0000
Message-ID: <10416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10416
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got /dev/mmcblk0 on a live CD with these options:

```
X86_INTEL_LPSS y
PINCTRL_BAYTRAIL y
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10416
base-commit: 840d5489a53ab90c9c726ab46661b1c8c7703d0f
