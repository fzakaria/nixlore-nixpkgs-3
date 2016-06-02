From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Laptop overheating caused by gnome tracker
Date: Thu, 02 Jun 2016 10:19:03 +0000
Message-ID: <15921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15921
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

My XPS 13 Laptop suddenly started overheating while closed in my backpack. After ripping the battery out, waiting for it to cool down and rebooting I saw that tracker was consuming 99% CPU, so I killed it.

![screenshot from 2016-06-02 12-14-22](https://cloud.githubusercontent.com/assets/741807/15741847/d14b8c1c-28bb-11e6-8f0a-c8dec7cdef0e.png)
### Steps to reproduce
## Technical details
- System: 16.09pre84211.d231cdf (Flounder)
- nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre84211.d231cdf"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15921
