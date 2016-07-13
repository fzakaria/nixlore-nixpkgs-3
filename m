From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Mesos slave URI fetcher chokes on .tgz
Date: Wed, 13 Jul 2016 12:34:59 +0000
Message-ID: <16917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16917
X-GitHub-Login: moretea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Apache Mesos' [fetcher implementation](https://github.com/apache/mesos/blob/ae0aee6e2bdecfe67a244cb5a5b343acaa2876d6/src/launcher/fetcher.cpp#L63-80) depends on several decompressors.
### Steps to reproduce

Follow the steps in https://github.com/moretea/nixpkgs-mesos-fetcher-fail/blob/master/README.md
## Technical details
- System: `unstable, 16.09pre85931.125ffff (Flounder)`
- Nix version: `nix-env (Nix) 1.11.2`
- Nixpkgs version: `"16.09pre85639.453086a"`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16917
