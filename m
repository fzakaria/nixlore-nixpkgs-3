From: "marcinfalkiewicz" <marcinfalkiewicz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] allow for using LUKS devices with detached header
Date: Mon, 29 Jun 2015 09:09:25 +0000
Message-ID: <8554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8554
X-GitHub-Login: marcinfalkiewicz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds ability to use LUKS devices with detached header, so only encrypted data are kept on disks (just like 'plain' mode works).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8554
base-commit: 5ade71b1d748283bd1fd1c8266e5fc077cce9ddb
