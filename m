From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hydra is broken on master
Date: Thu, 31 May 2018 10:28:42 +0000
Message-ID: <41307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41307
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Due to darcs being broken: #41306

### Steps to reproduce
`nix-build '<nixpkgs>' -A hydra`

## Technical details
nixpkgs rev 288ce0cb845c03fafa1f3c673440e9922f22131a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41307
