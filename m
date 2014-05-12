From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] dhcpcd: Allow adding hook code
Date: Mon, 12 May 2014 13:09:08 +0000
Message-ID: <2625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2625
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds config.networking.dhcpcd.runHook which allows modules to declare shell code to run on dhcpcd events.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2625
base-commit: 7d3dcd9a8c36bf33314a664c9d7c90b7ef4d73dd
