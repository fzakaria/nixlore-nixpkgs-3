From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] alsa-utils: fix alsa-info.sh
Date: Tue, 22 Dec 2015 18:59:32 +0000
Message-ID: <11882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11882
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The script was missing lspci and using which.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11882
base-commit: e16d3d0d8ac896f0afa7636f24935fcf31d7553e
