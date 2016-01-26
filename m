From: "heydojo" <heydojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sddm: add numlock switch
Date: Tue, 26 Jan 2016 06:21:08 +0000
Message-ID: <12619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12619
X-GitHub-Login: heydojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- added numlock on boot switch
- simply add :
  services.xserver.displayManager.sddm.autoNumlock = true;
  to configuration.nix and sddm will start
  with numlock enabled.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12619
base-commit: ba0dcb95ad6a11c8fa576f73832d42618279df99
