From: "ktosiek" <ktosiek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Making machine-id available in build-fhs-userenv environments
Date: Sun, 01 Mar 2015 12:49:20 +0000
Message-ID: <6614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6614
X-GitHub-Login: ktosiek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR fixes linking from /etc to /host-etc, and adds /etc/machine-id to those links. It fixes a problem with PulseAudio clients not being able to connect to the server running at host, by allowing programs in the userenv to connect to host's DBus (I don't know why, but this fixed sound in steam games for me).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6614
base-commit: 51b85cee319ec6a7de5d41f2c63a422ebb577073
