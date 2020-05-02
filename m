From: "KaneTW" <KaneTW@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidia_x11 uses non-standard ICD filename
Date: Sat, 02 May 2020 23:27:16 +0000
Message-ID: <86620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86620
X-GitHub-Login: KaneTW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nvidia_x11 uses a non-standard ICD filename: nvidia.json instead of nvidia_icd.json. This breaks applications that rely on nvidia_icd.json existing (e.g. NixGL).

https://github.com/NixOS/nixpkgs/blob/f2d1041b6b5ba35662d1ffd53d2cdfd89951807e/pkgs/os-specific/linux/nvidia-x11/builder.sh#L76

---
GitHub: https://github.com/NixOS/nixpkgs/issues/86620
