From: "Ninlives" <Ninlives@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [Feature request] Customize grub theme
Date: Sun, 20 Jan 2019 13:39:02 +0000
Message-ID: <54373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54373
X-GitHub-Login: Ninlives
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd like to use the same grub theme as the live cd but there is no easy way to do that. I could use `boot.loader.grub.extraPrepareConfig` to copy the theme file to `/boot` and use `extraConfig` the set the theme but I didn't find an option to set per submenu config.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54373
