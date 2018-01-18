From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linuxPackages.perf doesn't build on unstable
Date: Thu, 18 Jan 2018 16:00:31 +0000
Message-ID: <34013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34013
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


First failing build (4.9.76, but not always): https://hydra.nixos.org/build/67694283
Latest (4.9.77): https://hydra.nixos.org/build/67712846/nixlog/1

Looking through the changes for any obvious culprits...

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34013
