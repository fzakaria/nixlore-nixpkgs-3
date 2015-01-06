From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] modprobe: wrap all of kmod
Date: Tue, 06 Jan 2015 00:09:35 +0000
Message-ID: <5593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5593
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes `modprobe` in shell taking `kmod` binary from PATH instead of using our wrapped version.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/5593
base-commit: 0b8ac6b791ce13d841aebb8b42d0f6817fe14448
