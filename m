From: "mrVanDalo" <mrVanDalo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] rustc: mark compileprocess as timeconsuming
Date: Thu, 24 Jan 2019 17:33:55 +0000
Message-ID: <54548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54548
X-GitHub-Login: mrVanDalo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Hydra is failing to build rustc, because of timeout: https://hydra.nixos.org/build/87373242

@grahamc @Mic92

---
GitHub: https://github.com/NixOS/nixpkgs/pull/54548
base-commit: 2e799b5596de4e6b6d85ac0150b356f67ce54c97
