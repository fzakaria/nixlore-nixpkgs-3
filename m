From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] fix firefox 60
Date: Sun, 25 Aug 2019 07:25:22 +0000
Message-ID: <67426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67426
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since a rust update #66686, browsers based on Firefox 60 ESR [didn't build anymore](https://hydra.nixos.org/build/99246893):
> error: trait objects without an explicit `dyn` are deprecated

- [x] verify the `firefox-esr-60` build (at least)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67426
base-commit: 2e6bf42a2207d5ecfe6e67de2def6e004a0eb1f1
