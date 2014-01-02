From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Fix networkmanager-pptp
Date: Thu, 02 Jan 2014 17:04:42 +0000
Message-ID: <1452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1452
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The expression for networkmanager-pptp has the wrong sha256 sum. The module for NixOS also needs to register the service with D-Bus and NetworkManager.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/1452
base-commit: 7fd542fad9def2c4b6a20c226e29c868e1eae672
