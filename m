From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] su: Make the su package a provider of only the su binary
Date: Sat, 05 Apr 2014 20:45:22 +0000
Message-ID: <2136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2136
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally, provide su with the base system and remove su from the
util-linux package as it is now provided by shadow.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/2136
base-commit: 923372335321e996b0088ca6aa43ab43fbf3729b
