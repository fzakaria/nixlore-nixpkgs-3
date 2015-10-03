From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] build the crontab localy, there is nothing to gain from building it remotely
Date: Sat, 03 Oct 2015 06:36:25 +0000
Message-ID: <10195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10195
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i discovered this after nix copied the entire system closure just to copy a one crontab input file to the output

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10195
base-commit: 3a658f4c41d9e30c31d366f2388c69181e8cb3d1
