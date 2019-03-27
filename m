From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 19.03 fails to run keybase service because it refuses to run as root
Date: Wed, 27 Mar 2019 08:04:21 +0000
Message-ID: <58426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58426
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 19.03, the keybase service no longer starts as it refuses to start as root user. It says that it should be started as a user service.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/58426
